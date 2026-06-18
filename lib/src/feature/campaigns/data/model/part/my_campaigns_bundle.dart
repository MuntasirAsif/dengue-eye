part of '../campaign_models.dart';

class MyCampaignsBundle {
  final List<CampaignModel> created;
  final List<CampaignModel> joined;
  final List<CampaignModel> pending;
  final List<CampaignModel> rejected;
  final List<CampaignModel> managed;

  const MyCampaignsBundle({
    this.created = const [],
    this.joined = const [],
    this.pending = const [],
    this.rejected = const [],
    this.managed = const [],
  });

  factory MyCampaignsBundle.fromJson(Map<String, dynamic> json) {
    List<CampaignModel> readList(String key) {
      final raw = json[key];
      if (raw is List) {
        return raw
            .whereType<Map<String, dynamic>>()
            .map(CampaignModel.fromJson)
            .toList();
      }
      if (raw is Map<String, dynamic>) {
        final items = raw['items'];
        if (items is List) {
          return items
              .whereType<Map<String, dynamic>>()
              .map(CampaignModel.fromJson)
              .toList();
        }
      }
      return const <CampaignModel>[];
    }

    return MyCampaignsBundle(
      created: readList('created'),
      joined: readList('joined'),
      pending: readList('pending'),
      rejected: readList('rejected'),
      managed: readList('managed'),
    );
  }
}
