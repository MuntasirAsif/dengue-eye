part of '../report_view_model.dart';

enum ReportStage { idle, pickingImage, awaitingGps, submitting, success, failed }

class ReportSubmission {
  final String? idempotencyKey;
  final String? reportId;
  final String? status;
  final String? error;
  final String? rejectionReason;
  final String? riskTier;
  final String? ward;
  final ReportStage stage;
  final ReportDetailModel? detail;

  const ReportSubmission({
    this.idempotencyKey,
    this.reportId,
    this.status,
    this.error,
    this.rejectionReason,
    this.riskTier,
    this.ward,
    this.stage = ReportStage.idle,
    this.detail,
  });

  ReportSubmission copyWith({
    String? idempotencyKey,
    String? reportId,
    String? status,
    String? error,
    String? rejectionReason,
    String? riskTier,
    String? ward,
    ReportStage? stage,
    ReportDetailModel? detail,
    bool clearError = false,
    bool clearReport = false,
  }) {
    return ReportSubmission(
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      reportId: clearReport ? null : (reportId ?? this.reportId),
      status: clearReport ? null : (status ?? this.status),
      error: clearError ? null : (error ?? this.error),
      rejectionReason: clearReport ? null : (rejectionReason ?? this.rejectionReason),
      riskTier: clearReport ? null : (riskTier ?? this.riskTier),
      ward: clearReport ? null : (ward ?? this.ward),
      stage: stage ?? this.stage,
      detail: clearReport ? null : (detail ?? this.detail),
    );
  }
}

class ReportSubmissionState {
  final File? image;
  final String? annotation;
  final GpsFix? gps;
  final bool gpsLoading;
  final String? gpsError;
  final GpsFailureReason? gpsFailure;
  final ReportSubmission submission;
  final bool processing;
  final List<ReportWsEvent> events;
  final String? reporterName;
  final String? reporterPhone;
  final String? sizeError;

  const ReportSubmissionState({
    this.image,
    this.annotation,
    this.gps,
    this.gpsLoading = false,
    this.gpsError,
    this.gpsFailure,
    this.submission = const ReportSubmission(),
    this.processing = false,
    this.events = const [],
    this.reporterName,
    this.reporterPhone,
    this.sizeError,
  });

  ReportSubmissionState copyWith({
    File? image,
    String? annotation,
    GpsFix? gps,
    bool? gpsLoading,
    String? gpsError,
    GpsFailureReason? gpsFailure,
    ReportSubmission? submission,
    bool? processing,
    List<ReportWsEvent>? events,
    String? reporterName,
    String? reporterPhone,
    String? sizeError,
    bool clearImage = false,
    bool clearGps = false,
    bool clearSizeError = false,
  }) {
    return ReportSubmissionState(
      image: clearImage ? null : (image ?? this.image),
      annotation: annotation ?? this.annotation,
      gps: clearGps ? null : (gps ?? this.gps),
      gpsLoading: gpsLoading ?? this.gpsLoading,
      gpsError: clearGps ? null : (gpsError ?? this.gpsError),
      gpsFailure: clearGps ? null : (gpsFailure ?? this.gpsFailure),
      submission: submission ?? this.submission,
      processing: processing ?? this.processing,
      events: events ?? this.events,
      reporterName: reporterName ?? this.reporterName,
      reporterPhone: reporterPhone ?? this.reporterPhone,
      sizeError: clearSizeError ? null : (sizeError ?? this.sizeError),
    );
  }

  bool get canSubmit =>
      image != null &&
      gps != null &&
      !gpsLoading &&
      submission.stage != ReportStage.submitting &&
      submission.stage != ReportStage.success;
}
