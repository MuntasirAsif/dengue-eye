part of '../report_models.dart';

class MyReportItem {
  final String? id;
  final String? thumbnailUrl;
  final String? imageUrl;
  final String? siteType;
  final String? riskTier;
  final String? wardName;
  final String? wardNo;
  final String? ward;
  final String? displayLocation;
  final String? status;
  final String? annotation;
  final double? visionScore;
  final DateTime? createdAt;

  const MyReportItem({
    this.id,
    this.thumbnailUrl,
    this.imageUrl,
    this.siteType,
    this.riskTier,
    this.wardName,
    this.wardNo,
    this.ward,
    this.displayLocation,
    this.status,
    this.annotation,
    this.visionScore,
    this.createdAt,
  });

  factory MyReportItem.fromJson(Map<String, dynamic> json) {
    return MyReportItem(
      id: json['id']?.toString() ?? json['report_id']?.toString(),
      thumbnailUrl: json['thumbnail_url']?.toString(),
      imageUrl: json['image_url']?.toString(),
      siteType: json['site_type']?.toString(),
      riskTier: json['risk_tier']?.toString(),
      wardName: json['ward_name']?.toString(),
      wardNo: json['ward_no']?.toString(),
      ward: json['ward']?.toString(),
      displayLocation: json['display_location']?.toString(),
      status: json['status']?.toString(),
      annotation: json['annotation']?.toString(),
      visionScore: (json['vision_score'] as num?)?.toDouble() ??
          (json['ci_score'] as num?)?.toDouble(),
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? ''),
    );
  }
}
