part of '../map_models.dart';

class MapReportItem {
  final String id;
  final double? lat;
  final double? lng;
  final String? ward;
  final String? riskTier;
  final double? visionScore;
  final String? imageUrl;
  final String? thumbnailUrl;
  final String status;
  final String? createdAt;
  final String? annotation;

  const MapReportItem({
    required this.id,
    this.lat,
    this.lng,
    this.ward,
    this.riskTier,
    this.visionScore,
    this.imageUrl,
    this.thumbnailUrl,
    this.status = 'unknown',
    this.createdAt,
    this.annotation,
  });

  factory MapReportItem.fromJson(Map<String, dynamic> json) {
    return MapReportItem(
      id: json['id']?.toString() ?? '',
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      ward: json['ward']?.toString(),
      riskTier: json['risk_tier']?.toString(),
      visionScore: (json['vision_score'] as num?)?.toDouble(),
      imageUrl: json['image_url']?.toString(),
      thumbnailUrl: json['thumbnail_url']?.toString(),
      status: json['status']?.toString() ?? 'unknown',
      createdAt: json['created_at']?.toString(),
      annotation: json['annotation']?.toString(),
    );
  }
}
