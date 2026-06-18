part of '../report_models.dart';

class ReportDetailModel {
  final String? id;
  final String? status;
  final String? validationStatus;
  final String? siteType;
  final double? visionScore;
  final double? cbrsScore;
  final double? confidence;
  final String? riskTier;
  final String? wardNo;
  final String? wardName;
  final String? areaName;
  final String? displayLocation;
  final String? imageUrl;
  final String? thumbnailUrl;
  final String? recommendedAction;
  final String? annotation;
  final List<String> visualEvidence;
  final String? waterPresence;

  const ReportDetailModel({
    this.id,
    this.status,
    this.validationStatus,
    this.siteType,
    this.visionScore,
    this.cbrsScore,
    this.confidence,
    this.riskTier,
    this.wardNo,
    this.wardName,
    this.areaName,
    this.displayLocation,
    this.imageUrl,
    this.thumbnailUrl,
    this.recommendedAction,
    this.annotation,
    this.visualEvidence = const [],
    this.waterPresence,
  });

  factory ReportDetailModel.fromJson(Map<String, dynamic> json) {
    final evidence = json['visual_evidence'] ?? json['visualEvidence'];
    return ReportDetailModel(
      id: json['id']?.toString() ?? json['report_id']?.toString(),
      status: json['status']?.toString(),
      validationStatus: json['validation_status']?.toString(),
      siteType: json['site_type']?.toString(),
      visionScore: (json['vision_score'] as num?)?.toDouble() ??
          (json['ci_score'] as num?)?.toDouble(),
      cbrsScore: (json['cbrs_score'] as num?)?.toDouble(),
      confidence: (json['confidence'] as num?)?.toDouble(),
      riskTier: json['risk_tier']?.toString(),
      wardNo: json['ward_no']?.toString(),
      wardName: json['ward_name']?.toString(),
      areaName: json['area_name']?.toString(),
      displayLocation: json['display_location']?.toString(),
      imageUrl: json['image_url']?.toString(),
      thumbnailUrl: json['thumbnail_url']?.toString(),
      recommendedAction: json['recommended_action']?.toString(),
      annotation: json['annotation']?.toString(),
      visualEvidence: evidence is List
          ? evidence.map((e) => e.toString()).toList()
          : const [],
      waterPresence: json['water_presence']?.toString(),
    );
  }
}
