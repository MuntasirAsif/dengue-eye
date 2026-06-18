part of '../intelligence_models.dart';

class CampaignSuggestion {
  final String id;
  final String? generatedAt;
  final String? ward;
  final String? title;
  final String? description;
  final String? summaryEn;
  final String? summaryBn;
  final String? audioUrlEn;
  final String? audioStatusEn;
  final String? targetRisk;
  final String? operationalPriority;
  final List<String> suggestedActions;
  final double? priorityScore;

  const CampaignSuggestion({
    required this.id,
    this.generatedAt,
    this.ward,
    this.title,
    this.description,
    this.summaryEn,
    this.summaryBn,
    this.audioUrlEn,
    this.audioStatusEn,
    this.targetRisk,
    this.operationalPriority,
    this.suggestedActions = const [],
    this.priorityScore,
  });

  factory CampaignSuggestion.fromJson(Map<String, dynamic> json) {
    return CampaignSuggestion(
      id: json['id']?.toString() ?? '',
      generatedAt: json['generated_at']?.toString(),
      ward: json['ward']?.toString(),
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      summaryEn: json['summary_en']?.toString(),
      summaryBn: json['summary_bn']?.toString(),
      audioUrlEn: json['audio_url_en']?.toString(),
      audioStatusEn: json['audio_status_en']?.toString(),
      targetRisk: json['target_risk']?.toString(),
      operationalPriority: json['operational_priority']?.toString(),
      suggestedActions: (json['suggested_actions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const <String>[],
      priorityScore: (json['priority_score'] as num?)?.toDouble(),
    );
  }
}
