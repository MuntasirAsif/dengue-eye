part of '../map_models.dart';

class ForecastSummary {
  final String? forecastDate;
  final int totalWards;
  final int highRiskWards;
  final int criticalWards;
  final double? avgPredictedCases;
  final List<Map<String, dynamic>> topHotspots;

  const ForecastSummary({
    this.forecastDate,
    this.totalWards = 0,
    this.highRiskWards = 0,
    this.criticalWards = 0,
    this.avgPredictedCases,
    this.topHotspots = const [],
  });

  factory ForecastSummary.fromJson(Map<String, dynamic> json) {
    return ForecastSummary(
      forecastDate: json['forecast_date']?.toString(),
      totalWards: (json['total_wards'] as num?)?.toInt() ?? 0,
      highRiskWards: (json['high_risk_wards'] as num?)?.toInt() ?? 0,
      criticalWards: (json['critical_wards'] as num?)?.toInt() ?? 0,
      avgPredictedCases:
          (json['avg_predicted_cases'] as num?)?.toDouble(),
      topHotspots: (json['top_hotspots'] as List<dynamic>?)
              ?.whereType<Map<String, dynamic>>()
              .toList() ??
          const <Map<String, dynamic>>[],
    );
  }
}
