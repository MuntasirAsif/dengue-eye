part of '../reports_web_socket_service.dart';

enum WsConnectionState { idle, connecting, connected, disconnected, error }

class ReportWsEvent {
  final String type;
  final String? reportId;
  final String? status;
  final String? message;
  final String? ward;
  final String? riskTier;
  final double? visionScore;
  final String? reason;
  final String? error;
  final Map<String, dynamic> raw;

  const ReportWsEvent({
    required this.type,
    this.reportId,
    this.status,
    this.message,
    this.ward,
    this.riskTier,
    this.visionScore,
    this.reason,
    this.error,
    this.raw = const {},
  });

  factory ReportWsEvent.fromJson(Map<String, dynamic> json) {
    return ReportWsEvent(
      type: json['type']?.toString() ?? 'unknown',
      reportId: json['report_id']?.toString() ?? json['reportId']?.toString(),
      status: json['status']?.toString(),
      message: json['message']?.toString(),
      ward: json['ward']?.toString(),
      riskTier: json['risk_tier']?.toString(),
      visionScore: (json['vision_score'] as num?)?.toDouble(),
      reason: json['reason']?.toString(),
      error: json['error']?.toString(),
      raw: json,
    );
  }
}
