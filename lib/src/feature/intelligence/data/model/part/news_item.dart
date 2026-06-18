part of '../intelligence_models.dart';

class NewsItem {
  final String id;
  final String? generatedAt;
  final String? title;
  final String? summary;
  final String? summaryEn;
  final String? summaryBn;
  final String? audioUrlEn;
  final String? audioUrlBn;
  final String? audioStatusEn;
  final String? audioStatusBn;
  final String? ward;
  final String? severity;
  final String? operationalPriority;
  final String? content;
  final List<String> tags;

  const NewsItem({
    required this.id,
    this.generatedAt,
    this.title,
    this.summary,
    this.summaryEn,
    this.summaryBn,
    this.audioUrlEn,
    this.audioUrlBn,
    this.audioStatusEn,
    this.audioStatusBn,
    this.ward,
    this.severity,
    this.operationalPriority,
    this.content,
    this.tags = const [],
  });

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      id: json['id']?.toString() ?? '',
      generatedAt: json['generated_at']?.toString(),
      title: json['title']?.toString(),
      summary: json['summary']?.toString(),
      summaryEn: json['summary_en']?.toString(),
      summaryBn: json['summary_bn']?.toString(),
      audioUrlEn: json['audio_url_en']?.toString(),
      audioUrlBn: json['audio_url_bn']?.toString(),
      audioStatusEn: json['audio_status_en']?.toString(),
      audioStatusBn: json['audio_status_bn']?.toString(),
      ward: json['ward']?.toString(),
      severity: json['severity']?.toString(),
      operationalPriority: json['operational_priority']?.toString(),
      content: json['content']?.toString(),
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const <String>[],
    );
  }
}
