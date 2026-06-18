part of '../campaign_models.dart';

class CampaignPhoto {
  final String id;
  final String? imageUrl;
  final String? thumbnailUrl;
  final String? optimizedUrl;
  final String? photoType;
  final String? caption;
  final String? takenAt;
  final String? createdAt;
  final String? uploadedByName;

  const CampaignPhoto({
    required this.id,
    this.imageUrl,
    this.thumbnailUrl,
    this.optimizedUrl,
    this.photoType,
    this.caption,
    this.takenAt,
    this.createdAt,
    this.uploadedByName,
  });

  factory CampaignPhoto.fromJson(Map<String, dynamic> json) {
    return CampaignPhoto(
      id: json['id']?.toString() ?? '',
      imageUrl: json['image_url']?.toString() ?? json['url']?.toString(),
      thumbnailUrl: json['thumbnail_url']?.toString(),
      optimizedUrl: json['optimized_url']?.toString(),
      photoType: json['photo_type']?.toString(),
      caption: json['caption']?.toString(),
      takenAt: json['taken_at']?.toString(),
      createdAt: json['created_at']?.toString(),
      uploadedByName: json['uploaded_by_name']?.toString() ??
          json['user_display_name']?.toString(),
    );
  }
}
