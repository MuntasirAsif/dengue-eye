part of '../intelligence_models.dart';

class AlertItem {
  final String id;
  final String? generatedAt;
  final String? ward;
  final String? alertType;
  final String? severity;
  final String? title;
  final String? message;
  final String? createdAt;

  const AlertItem({
    required this.id,
    this.generatedAt,
    this.ward,
    this.alertType,
    this.severity,
    this.title,
    this.message,
    this.createdAt,
  });

  factory AlertItem.fromJson(Map<String, dynamic> json) {
    return AlertItem(
      id: json['id']?.toString() ?? '',
      generatedAt: json['generated_at']?.toString(),
      ward: json['ward']?.toString(),
      alertType: json['alert_type']?.toString(),
      severity: json['severity']?.toString(),
      title: json['title']?.toString(),
      message: json['message']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}
