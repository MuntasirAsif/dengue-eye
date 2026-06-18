part of '../map_models.dart';

class MapClusterFeature {
  final String clusterId;
  final String? name;
  final String? riskTier;
  final double? meanCbrs;
  final int reportCount;
  final double? centroidLng;
  final double? centroidLat;
  final String? createdAt;

  const MapClusterFeature({
    required this.clusterId,
    this.name,
    this.riskTier,
    this.meanCbrs,
    this.reportCount = 0,
    this.centroidLng,
    this.centroidLat,
    this.createdAt,
  });

  factory MapClusterFeature.fromFeatureJson(Map<String, dynamic> json) {
    final geom = json['geometry'] is Map<String, dynamic>
        ? json['geometry'] as Map<String, dynamic>
        : <String, dynamic>{};
    final coords = (geom['coordinates'] as List<dynamic>?) ?? const [];
    double? lng;
    double? lat;
    if (coords.length >= 2) {
      lng = (coords[0] as num?)?.toDouble();
      lat = (coords[1] as num?)?.toDouble();
    }

    final props = (json['properties'] is Map<String, dynamic>)
        ? json['properties'] as Map<String, dynamic>
        : <String, dynamic>{};

    final centroid = props['centroid'] is Map<String, dynamic>
        ? props['centroid'] as Map<String, dynamic>
        : null;
    final centroidGeom = centroid != null && centroid['geometry'] is Map<String, dynamic>
        ? centroid['geometry'] as Map<String, dynamic>
        : null;
    final centroidCoords = centroidGeom != null
        ? (centroidGeom['coordinates'] as List<dynamic>?) ?? const []
        : const [];

    return MapClusterFeature(
      clusterId:
          props['cluster_id']?.toString() ??
          props['id']?.toString() ??
          '',
      name: props['name']?.toString(),
      riskTier: props['risk_tier']?.toString(),
      meanCbrs: (props['mean_cbrs'] as num?)?.toDouble(),
      reportCount: (props['report_count'] as num?)?.toInt() ?? 0,
      centroidLng: centroidCoords.isNotEmpty
          ? (centroidCoords[0] as num?)?.toDouble()
          : lng,
      centroidLat: centroidCoords.length >= 2
          ? (centroidCoords[1] as num?)?.toDouble()
          : lat,
      createdAt: props['created_at']?.toString(),
    );
  }
}
