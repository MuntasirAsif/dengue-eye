part of '../campaign_models.dart';

class CampaignTask {
  final String id;
  final String? title;
  final String? description;
  final String status;
  final String? assigneeName;
  final String? dueAt;

  const CampaignTask({
    required this.id,
    this.title,
    this.description,
    this.status = 'pending',
    this.assigneeName,
    this.dueAt,
  });

  factory CampaignTask.fromJson(Map<String, dynamic> json) {
    return CampaignTask(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      status: json['status']?.toString() ?? 'pending',
      assigneeName: json['assignee_name']?.toString(),
      dueAt: json['due_at']?.toString(),
    );
  }
}
