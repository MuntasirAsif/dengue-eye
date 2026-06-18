// Hand-written models for the Me tab and account-related endpoints.

class ContributionStats {
  final int totalReports;
  final int completedReports;
  final int rejectedReports;
  final int highRiskReports;
  final int criticalReports;
  final int wardsContributed;
  final int campaignCount;
  final int approvedCampaignPhotos;
  final int completedTasks;
  final int pendingJoinRequests;
  final String? lastSubmissionAt;
  final int contributionScore;

  const ContributionStats({
    this.totalReports = 0,
    this.completedReports = 0,
    this.rejectedReports = 0,
    this.highRiskReports = 0,
    this.criticalReports = 0,
    this.wardsContributed = 0,
    this.campaignCount = 0,
    this.approvedCampaignPhotos = 0,
    this.completedTasks = 0,
    this.pendingJoinRequests = 0,
    this.lastSubmissionAt,
    this.contributionScore = 0,
  });

  factory ContributionStats.fromJson(Map<String, dynamic> json) {
    return ContributionStats(
      totalReports: (json['total_reports'] as num?)?.toInt() ?? 0,
      completedReports: (json['completed_reports'] as num?)?.toInt() ?? 0,
      rejectedReports: (json['rejected_reports'] as num?)?.toInt() ?? 0,
      highRiskReports: (json['high_risk_reports'] as num?)?.toInt() ?? 0,
      criticalReports: (json['critical_reports'] as num?)?.toInt() ?? 0,
      wardsContributed: (json['wards_contributed'] as num?)?.toInt() ?? 0,
      campaignCount: (json['campaign_count'] as num?)?.toInt() ?? 0,
      approvedCampaignPhotos:
          (json['approved_campaign_photos'] as num?)?.toInt() ?? 0,
      completedTasks: (json['completed_tasks'] as num?)?.toInt() ?? 0,
      pendingJoinRequests:
          (json['pending_join_requests'] as num?)?.toInt() ?? 0,
      lastSubmissionAt: json['last_submission_at']?.toString(),
      contributionScore:
          (json['contribution_score'] as num?)?.toInt() ?? 0,
    );
  }
}

class ActivityItem {
  final String type;
  final String? reportId;
  final String? campaignId;
  final String? status;
  final String? riskTier;
  final String? ward;
  final String? createdAt;
  final String? processedAt;
  final String? message;

  const ActivityItem({
    required this.type,
    this.reportId,
    this.campaignId,
    this.status,
    this.riskTier,
    this.ward,
    this.createdAt,
    this.processedAt,
    this.message,
  });

  factory ActivityItem.fromJson(Map<String, dynamic> json) {
    return ActivityItem(
      type: json['type']?.toString() ?? 'event',
      reportId: json['report_id']?.toString(),
      campaignId: json['campaign_id']?.toString(),
      status: json['status']?.toString(),
      riskTier: json['risk_tier']?.toString(),
      ward: json['ward']?.toString(),
      createdAt: json['created_at']?.toString(),
      processedAt: json['processed_at']?.toString(),
      message: json['message']?.toString(),
    );
  }
}

class AvatarUploadResponse {
  final String? avatarUrl;
  final String? avatarThumbnailUrl;
  final Map<String, dynamic> user;

  const AvatarUploadResponse({
    this.avatarUrl,
    this.avatarThumbnailUrl,
    this.user = const {},
  });

  factory AvatarUploadResponse.fromJson(Map<String, dynamic> json) {
    return AvatarUploadResponse(
      avatarUrl: json['avatar_url']?.toString(),
      avatarThumbnailUrl: json['avatar_thumbnail_url']?.toString(),
      user: (json['user'] is Map<String, dynamic>)
          ? json['user'] as Map<String, dynamic>
          : const <String, dynamic>{},
    );
  }
}
