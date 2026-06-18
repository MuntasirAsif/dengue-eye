part of '../intelligence_models.dart';

class AnalysisAudioItem {
  final String id;
  final String? generatedAt;
  final String? createdAt;
  final String? summaryEn;
  final String? summaryBn;
  final String? audioUrlEn;
  final String? audioUrlBn;
  final String? audioStatusEn;
  final String? audioStatusBn;
  final String? audioErrorEn;
  final String? audioErrorBn;
  final String? riskLevel;
  final String? topHotspot;
  final String? topHotspotWard;
  final int? affectedWardCount;
  final int? affectedWardsCount;
  final String? forecastTrend;
  final Map<String, dynamic> structuredPayload;

  const AnalysisAudioItem({
    required this.id,
    this.generatedAt,
    this.createdAt,
    this.summaryEn,
    this.summaryBn,
    this.audioUrlEn,
    this.audioUrlBn,
    this.audioStatusEn,
    this.audioStatusBn,
    this.audioErrorEn,
    this.audioErrorBn,
    this.riskLevel,
    this.topHotspot,
    this.topHotspotWard,
    this.affectedWardCount,
    this.affectedWardsCount,
    this.forecastTrend,
    this.structuredPayload = const {},
  });

  factory AnalysisAudioItem.fromJson(Map<String, dynamic> json) {
    return AnalysisAudioItem(
      id: json['id']?.toString() ?? '',
      generatedAt: json['generated_at']?.toString(),
      createdAt: json['created_at']?.toString(),
      summaryEn: json['summary_en']?.toString(),
      summaryBn: json['summary_bn']?.toString(),
      audioUrlEn: json['audio_url_en']?.toString(),
      audioUrlBn: json['audio_url_bn']?.toString(),
      audioStatusEn: json['audio_status_en']?.toString(),
      audioStatusBn: json['audio_status_bn']?.toString(),
      audioErrorEn: json['audio_error_en']?.toString(),
      audioErrorBn: json['audio_error_bn']?.toString(),
      riskLevel: json['risk_level']?.toString(),
      topHotspot: json['top_hotspot']?.toString(),
      topHotspotWard: json['top_hotspot_ward']?.toString(),
      affectedWardCount: (json['affected_ward_count'] as num?)?.toInt(),
      affectedWardsCount: (json['affected_wards_count'] as num?)?.toInt(),
      forecastTrend: json['forecast_trend']?.toString(),
      structuredPayload: _extractStructuredPayload(json),
    );
  }

  static Map<String, dynamic> _extractStructuredPayload(Map<String, dynamic> json) {
    final candidates = [
      json['structured_payload'],
      json['structuredPayload'],
      json['metadata'] is Map ? (json['metadata'] as Map)['structured_payload'] : null,
      json['metadata'] is Map ? (json['metadata'] as Map)['structuredPayload'] : null,
    ];
    for (final c in candidates) {
      if (c is Map) return c.cast<String, dynamic>();
    }
    return const <String, dynamic>{};
  }
}
