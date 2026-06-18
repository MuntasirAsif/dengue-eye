part of '../report_models.dart';

class NearbyReportSummary {
  final int nearbyReportsCount;
  final int activeClustersCount;
  final double? outbreakProbability;

  const NearbyReportSummary({
    this.nearbyReportsCount = 0,
    this.activeClustersCount = 0,
    this.outbreakProbability,
  });

  factory NearbyReportSummary.fromJson(Map<String, dynamic> json) {
    return NearbyReportSummary(
      nearbyReportsCount:
          (json['nearby_reports_count'] as num?)?.toInt() ?? 0,
      activeClustersCount:
          (json['active_clusters_count'] as num?)?.toInt() ?? 0,
      outbreakProbability: (json['outbreak_probability'] as num?)?.toDouble(),
    );
  }
}
