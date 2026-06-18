part of '../report_models.dart';

class ReportUploadResponse {
  final String? reportId;
  final String? status;
  final String? message;
  final String? idempotencyKey;

  const ReportUploadResponse({
    this.reportId,
    this.status,
    this.message,
    this.idempotencyKey,
  });

  factory ReportUploadResponse.fromJson(Map<String, dynamic> json) {
    return ReportUploadResponse(
      reportId: json['report_id']?.toString() ?? json['id']?.toString(),
      status: json['status']?.toString(),
      message: json['message']?.toString(),
      idempotencyKey: json['idempotency_key']?.toString(),
    );
  }
}
