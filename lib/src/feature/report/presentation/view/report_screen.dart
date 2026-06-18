import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/location/gps_service.dart';
import '../../../../../core/service/websocket/reports_web_socket_service.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/animations/screen_animations.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_button.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../utils/report_error_messages.dart';
import '../view_model/report_view_model.dart';

part 'part/report_header.dart';
part 'part/report_progress.dart';
part 'part/report_photo_capture.dart';
part 'part/report_photo_tips.dart';
part 'part/report_location.dart';
part 'part/report_form_field.dart';
part 'part/report_ready_summary.dart';
part 'part/report_submit.dart';
part 'part/report_dialogs.dart';

class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({super.key});

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  late final TextEditingController _annotationController;
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    final initial = ref.read(reportViewModelProvider);
    _annotationController = TextEditingController(text: initial.annotation);
    _nameController = TextEditingController(text: initial.reporterName);
    _phoneController = TextEditingController(text: initial.reporterPhone);
  }

  @override
  void dispose() {
    _annotationController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _showImageSourceSheet() async {
    await _showImageSourceSheetImpl(context, ref);
  }

  Future<void> _confirmReset() async {
    final confirmed = await _confirmResetImpl(context, ref);
    if (confirmed == true) {
      ref.read(reportViewModelProvider.notifier).clearPhotoAndLocation();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reportViewModelProvider);
    final vm = ref.read(reportViewModelProvider.notifier);

    ref.listen<ReportSubmissionState>(reportViewModelProvider, (prev, next) {
      if (next.submission.stage == ReportStage.submitting &&
          next.submission.reportId != null) {
        vm.cancelPoller();
        context.push('${RouteConst.processing}?id=${next.submission.reportId}');
      } else if (next.submission.stage == ReportStage.success &&
          next.submission.detail != null &&
          prev?.submission.detail == null) {
        context.push('${RouteConst.analysis}?id=${next.submission.reportId}');
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _AppBarHeader(
              wsState: ref.watch(reportsWebSocketServiceProvider).currentState,
              canReset: state.image != null || state.gps != null,
              onReset: _confirmReset,
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _WelcomeCard(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _StepProgress(imageOk: state.image != null, gpsOk: state.gps != null),
                        14.verticalSpace,
                        _PhotoCaptureArea(image: state.image, onPickTap: _showImageSourceSheet),
                        10.verticalSpace,
                        _PhotoTips(),
                        14.verticalSpace,
                        _LocationCard(
                          state: state,
                          onRefresh: vm.refreshLocation,
                          onOpenSettings: () {
                            final reason = state.gpsFailure;
                            if (reason == GpsFailureReason.permissionDeniedForever ||
                                reason == GpsFailureReason.permissionDenied) {
                              vm.openAppSettings();
                            } else {
                              vm.openLocationSettings();
                            }
                          },
                        ),
                        14.verticalSpace,
                        _FriendlyField(
                          label: "What's at the site?",
                          helper: 'Optional — a short note helps operations verify the AI finding',
                          placeholder: "E.g. 'Standing water in the open drain next to the school gate'",
                          controller: _annotationController,
                          onChanged: vm.setAnnotation,
                          maxLength: 280, minLines: 2, maxLines: 4,
                        ),
                        12.verticalSpace,
                        _FriendlyField(
                          label: 'Your name',
                          helper: 'Optional — how operations will credit this report',
                          placeholder: 'Leave blank to submit anonymously',
                          controller: _nameController,
                          onChanged: vm.setReporterName, maxLength: 80,
                        ),
                        12.verticalSpace,
                        _FriendlyField(
                          label: 'Phone number',
                          helper: 'Optional — only used by operations if they need to follow up',
                          placeholder: '01XXXXXXXXX',
                          controller: _phoneController,
                          onChanged: vm.setReporterPhone, maxLength: 20,
                        ),
                        if (state.sizeError != null) ...[
                          12.verticalSpace,
                          _ErrorCard(message: state.sizeError!, onRetry: () => vm.setAnnotation(state.annotation ?? '')),
                        ],
                        16.verticalSpace,
                        if (state.image != null && state.gps != null)
                          _ReadySummary(
                            imageOk: state.image != null, gpsOk: state.gps != null,
                            hasNote: (state.annotation ?? '').trim().isNotEmpty,
                          ),
                        12.verticalSpace,
                        _SubmitButton(
                          state: state,
                          onPressed: state.canSubmit
                              ? () async {
                                  final ok = await vm.submit();
                                  if (!ok && context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(state.submission.error ?? 'Could not send the report.')),
                                    );
                                  }
                                }
                              : null,
                        ),
                        if (state.submission.error != null) ...[
                          12.verticalSpace,
                          _ErrorCard(message: state.submission.error!, onRetry: () => vm.setAnnotation(state.annotation ?? '')),
                        ],
                        16.verticalSpace,
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
