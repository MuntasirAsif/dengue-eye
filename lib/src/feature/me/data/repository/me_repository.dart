import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;

import '../../../../../core/service/network/rest_client.dart';
import '../model/me_models.dart';

class MeRepository {
  MeRepository(this._restClient);

  final RestClient _restClient;

  Future<AvatarUploadResponse?> uploadAvatar(File imageFile) async {
    final fileName = p.basename(imageFile.path);
    final ext = p.extension(fileName).toLowerCase();
    final mime = switch (ext) {
      '.png' => MediaType('image', 'png'),
      '.webp' => MediaType('image', 'webp'),
      _ => MediaType('image', 'jpeg'),
    };
    final form = FormData.fromMap({
      'image': await MultipartFile.fromFile(
        imageFile.path,
        filename: fileName,
        contentType: mime,
      ),
    });
    final response = await _restClient.uploadAvatar(form);
    if (response.data is Map<String, dynamic>) {
      return AvatarUploadResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    return null;
  }

  ActivityItem _decodeActivity(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      return ActivityItem.fromJson(raw);
    }
    return ActivityItem(type: 'event');
  }

  Future<List<ActivityItem>> fetchActivity({
    int? limit,
    int? offset,
  }) async {
    final response = await _restClient.fetchMyActivity(
      limit: limit,
      offset: offset,
    );
    final data = response.data;
    if (data is Map<String, dynamic>) {
      final items = data['items'];
      if (items is List) {
        return items
            .whereType<dynamic>()
            .map(_decodeActivity)
            .toList();
      }
    }
    if (data is List) {
      return data
          .whereType<dynamic>()
          .map(_decodeActivity)
          .toList();
    }
    return const [];
  }

  Future<ContributionStats?> fetchContributions() async {
    final response = await _restClient.fetchMyContributions();
    if (response.data is Map<String, dynamic>) {
      return ContributionStats.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    return null;
  }
}
