part of '../campaign_models.dart';

class CampaignsPage {
  final int total;
  final int limit;
  final int offset;
  final List<CampaignModel> items;

  const CampaignsPage({
    this.total = 0,
    this.limit = 20,
    this.offset = 0,
    this.items = const [],
  });

  factory CampaignsPage.fromJson(Map<String, dynamic> json) {
    final raw = (json['items'] as List<dynamic>?) ?? const <dynamic>[];
    return CampaignsPage(
      total: (json['total'] as num?)?.toInt() ?? raw.length,
      limit: (json['limit'] as num?)?.toInt() ?? 20,
      offset: (json['offset'] as num?)?.toInt() ?? 0,
      items: raw
          .whereType<Map<String, dynamic>>()
          .map(CampaignModel.fromJson)
          .toList(),
    );
  }
}
