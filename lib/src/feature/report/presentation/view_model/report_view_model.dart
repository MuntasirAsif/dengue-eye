import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../../../../../core/service/cache/cache_service.dart';
import '../../../../../core/service/geo/ward_lookup.dart';
import '../../../../../core/service/location/gps_service.dart';
import '../../../../../core/service/websocket/reports_web_socket_service.dart';
import '../../../reports/data/model/report_models.dart';
import '../../../reports/domain/provider/report_repository_provider.dart';
import '../utils/report_error_messages.dart';

part 'part/report_view_state.dart';
part 'part/report_view_providers.dart';

class ReportViewModel extends StateNotifier<ReportSubmissionState> {
  ReportViewModel(this._ref) : super(const ReportSubmissionState()) {
    _wsSub = _ref.read(reportsWebSocketServiceProvider).events.listen(_onWsEvent);
  }

  final Ref _ref;
  StreamSubscription<ReportWsEvent>? _wsSub;
  Timer? _statusPoller;

  Future<void> pickImage(ImageSource source) async {
    state = state.copyWith(sizeError: null, submission: state.submission.copyWith(stage: ReportStage.pickingImage));
    try {
      final file = await ImagePicker().pickImage(source: source, imageQuality: 80, maxWidth: 1600);
      if (file != null) {
        final picked = File(file.path);
        final bytes = await picked.length();
        if (bytes > 8 * 1024 * 1024) {
          state = state.copyWith(clearImage: true, sizeError: 'Photo is ${(bytes / 1024 / 1024).toStringAsFixed(1)} MB — please pick a smaller image (max 8 MB).', submission: const ReportSubmission(stage: ReportStage.idle));
          return;
        }
        state = state.copyWith(image: picked, clearSizeError: true, submission: const ReportSubmission(stage: ReportStage.idle));
      } else {
        state = state.copyWith(submission: const ReportSubmission(stage: ReportStage.idle));
      }
    } catch (e) {
      state = state.copyWith(submission: state.submission.copyWith(stage: ReportStage.failed, error: e.toString()));
    }
  }

  Future<void> refreshLocation() async {
    state = state.copyWith(gpsLoading: true, gpsError: null, submission: state.submission.copyWith(stage: ReportStage.awaitingGps));
    try {
      final result = await _ref.read(_gpsServiceProvider).getCurrentFix();
      if (result.ok) {
        state = state.copyWith(gps: result.fix, gpsLoading: false, submission: const ReportSubmission(stage: ReportStage.idle));
        return;
      }
      final reason = result.failure ?? GpsFailureReason.unknown;
      state = state.copyWith(gpsLoading: false, gpsError: ReportErrorMessages.forGpsFailure(reason), gpsFailure: reason, submission: const ReportSubmission(stage: ReportStage.idle));
    } catch (e) {
      state = state.copyWith(gpsLoading: false, gpsError: ReportErrorMessages.forGpsFailure(GpsFailureReason.unknown), gpsFailure: GpsFailureReason.unknown, submission: const ReportSubmission(stage: ReportStage.idle));
    }
  }

  Future<void> openLocationSettings() async => _ref.read(_gpsServiceProvider).openLocationSettings();
  Future<void> openAppSettings() async => _ref.read(_gpsServiceProvider).openAppSettings();

  void setAnnotation(String value) => state = state.copyWith(annotation: value);
  void setReporterName(String value) => state = state.copyWith(reporterName: value);
  void setReporterPhone(String value) => state = state.copyWith(reporterPhone: value);
  void cancelPoller() { _statusPoller?.cancel(); _statusPoller = null; }
  void clearImage() => state = state.copyWith(clearImage: true, submission: const ReportSubmission(stage: ReportStage.idle));

  void clearPhotoAndLocation() {
    state = state.copyWith(clearImage: true, clearGps: true, gpsLoading: false, submission: const ReportSubmission(stage: ReportStage.idle));
  }

  Future<bool> submit() async {
    if (!state.canSubmit) return false;
    final gps = state.gps;
    final image = state.image;
    if (gps == null || image == null) return false;

    final key = const Uuid().v4();
    state = state.copyWith(submission: ReportSubmission(stage: ReportStage.submitting, idempotencyKey: key));

    try {
      final repo = _ref.read(reportRepositoryProvider);
      final response = await repo.uploadImage(
        imageFile: image, lat: gps.latitude, lng: gps.longitude,
        idempotencyKey: key, annotation: state.annotation,
        reporterName: state.reporterName, reporterPhone: state.reporterPhone,
      );
      if (response == null) {
        state = state.copyWith(submission: state.submission.copyWith(stage: ReportStage.failed, error: 'We could not send your report. Please try again.'));
        return false;
      }
      state = state.copyWith(submission: state.submission.copyWith(stage: ReportStage.success, reportId: response.reportId, status: response.status), processing: true, events: const []);
      if (response.reportId != null) _startStatusPolling(response.reportId!);
      return true;
    } catch (e) {
      state = state.copyWith(submission: state.submission.copyWith(stage: ReportStage.failed, error: ReportErrorMessages.forSubmit(e)));
      return false;
    }
  }

  void _startStatusPolling(String reportId) {
    _statusPoller?.cancel();
    _statusPoller = Timer.periodic(const Duration(seconds: 3), (_) => _pollStatus(reportId));
  }

  Future<void> _pollStatus(String reportId) async {
    try {
      final repo = _ref.read(reportRepositoryProvider);
      final status = await repo.fetchStatus(reportId);
      if (status == null) return;
      if (status.status == 'completed' || status.status == 'rejected' || status.status == 'failed') {
        _statusPoller?.cancel();
        if (status.status == 'completed') {
          final detail = await repo.fetchDetail(reportId);
          state = state.copyWith(submission: state.submission.copyWith(stage: ReportStage.success, status: status.status, ward: status.ward, riskTier: status.riskTier, detail: detail), processing: false);
        } else {
          state = state.copyWith(submission: state.submission.copyWith(stage: ReportStage.failed, status: status.status, rejectionReason: status.rejectionReason ?? status.processingError), processing: false);
        }
      }
    } catch (_) {}
  }

  void _onWsEvent(ReportWsEvent event) {
    if (event.type == 'ping') return;
    if (state.submission.reportId == null) return;
    if (event.reportId != null && event.reportId != state.submission.reportId) return;

    final updated = List<ReportWsEvent>.from(state.events)..add(event);
    state = state.copyWith(events: updated);

    if (event.type == 'report_completed') {
      _statusPoller?.cancel();
      _loadDetail(state.submission.reportId!);
    } else if (event.type == 'report_rejected' || event.type == 'report_failed') {
      _statusPoller?.cancel();
      final rawReason = event.reason ?? event.error;
      state = state.copyWith(processing: false, submission: state.submission.copyWith(stage: ReportStage.failed, status: event.status, rejectionReason: rawReason, error: ReportErrorMessages.forRejectionReason(rawReason)));
    }
  }

  Future<void> _loadDetail(String reportId) async {
    try {
      final detail = await _ref.read(reportRepositoryProvider).fetchDetail(reportId);
      state = state.copyWith(processing: false, submission: state.submission.copyWith(stage: ReportStage.success, status: 'completed', detail: detail));
    } catch (_) {}
  }

  void reset() {
    _statusPoller?.cancel();
    state = const ReportSubmissionState();
  }

  @override
  void dispose() {
    _statusPoller?.cancel();
    _wsSub?.cancel();
    super.dispose();
  }
}
