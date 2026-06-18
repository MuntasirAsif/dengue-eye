part of '../report_models.dart';

class ReportStatusModel {
  final String status;
  final String? rejectionReason;
  final String? processingError;
  final String? ward;
  final String? riskTier;

  const ReportStatusModel({
    required this.status,
    this.rejectionReason,
    this.processingError,
    this.ward,
    this.riskTier,
  });

  factory ReportStatusModel.fromJson(Map<String, dynamic> json) {
    return ReportStatusModel(
      status: json['status']?.toString() ?? 'unknown',
      rejectionReason: json['rejection_reason']?.toString(),
      processingError: json['processing_error']?.toString(),
      ward: json['ward']?.toString(),
      riskTier: json['risk_tier']?.toString(),
    );
  }
}
