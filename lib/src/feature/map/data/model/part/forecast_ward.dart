part of '../map_models.dart';

class ForecastWard {
  final String? ward;
  final String? riskTier;
  final String? operationalPriority;
  final double? forecastScore;
  final double? mlForecastScore;
  final double? combinedHotspotScore;
  final double? structuralRiskScore;
  final double? breedingScore;
  final int? hotspotRank;
  final int? predictedCases;
  final double? confidenceScore;
  final Map<String, dynamic> rawProperties;

  const ForecastWard({
    this.ward,
    this.riskTier,
    this.operationalPriority,
    this.forecastScore,
    this.mlForecastScore,
    this.combinedHotspotScore,
    this.structuralRiskScore,
    this.breedingScore,
    this.hotspotRank,
    this.predictedCases,
    this.confidenceScore,
    this.rawProperties = const {},
  });

  factory ForecastWard.fromJson(Map<String, dynamic> json) {
    return ForecastWard(
      ward: json['ward']?.toString(),
      riskTier: json['risk_tier']?.toString(),
      operationalPriority: json['operational_priority']?.toString(),
      forecastScore: (json['forecast_score'] as num?)?.toDouble(),
      mlForecastScore: (json['ml_forecast_score'] as num?)?.toDouble(),
      combinedHotspotScore:
          (json['combined_hotspot_score'] as num?)?.toDouble(),
      structuralRiskScore:
          (json['structural_risk_score'] as num?)?.toDouble(),
      breedingScore: (json['breeding_score'] as num?)?.toDouble(),
      hotspotRank: (json['hotspot_rank'] as num?)?.toInt(),
      predictedCases: (json['predicted_cases'] as num?)?.toInt(),
      confidenceScore: (json['confidence_score'] as num?)?.toDouble(),
      rawProperties: json,
    );
  }
}
