part of '../campaign_models.dart';

class CampaignModel {
  final String id;
  final String? title;
  final String? description;
  final String? objective;
  final String? wardNo;
  final String? wardName;
  final String? displayLocation;
  final double? latitude;
  final double? longitude;
  final String status;
  final String visibility;
  final String? source;
  final String? startsAt;
  final String? endsAt;
  final String? createdAt;
  final String? bannerUrl;
  final int? memberCount;
  final int? photoCount;
  final int? taskCount;
  final String? viewerMembershipStatus;
  final List<String> suggestedActions;
  final Map<String, dynamic> rawProperties;

  const CampaignModel({
    required this.id,
    this.title,
    this.description,
    this.objective,
    this.wardNo,
    this.wardName,
    this.displayLocation,
    this.latitude,
    this.longitude,
    this.status = 'active',
    this.visibility = 'public',
    this.source,
    this.startsAt,
    this.endsAt,
    this.createdAt,
    this.bannerUrl,
    this.memberCount,
    this.photoCount,
    this.taskCount,
    this.viewerMembershipStatus,
    this.suggestedActions = const [],
    this.rawProperties = const {},
  });

  factory CampaignModel.fromJson(Map<String, dynamic> json) {
    return CampaignModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      objective: json['objective']?.toString(),
      wardNo: json['ward_no']?.toString() ?? json['ward']?.toString(),
      wardName: json['ward_name']?.toString(),
      displayLocation: json['display_location']?.toString(),
      latitude: (json['latitude'] as num?)?.toDouble() ??
          (json['lat'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble() ??
          (json['lng'] as num?)?.toDouble(),
      status: json['status']?.toString() ?? 'active',
      visibility: json['visibility']?.toString() ?? 'public',
      source: json['source']?.toString(),
      startsAt: json['starts_at']?.toString(),
      endsAt: json['ends_at']?.toString(),
      createdAt: json['created_at']?.toString(),
      bannerUrl:
          json['banner_url']?.toString() ?? json['cover_image_url']?.toString(),
      memberCount: (json['member_count'] as num?)?.toInt() ??
          (json['members_count'] as num?)?.toInt(),
      photoCount: (json['photo_count'] as num?)?.toInt(),
      taskCount: (json['task_count'] as num?)?.toInt(),
      viewerMembershipStatus: json['viewer_membership_status']?.toString(),
      suggestedActions: (json['suggested_actions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const <String>[],
      rawProperties: json,
    );
  }
}
