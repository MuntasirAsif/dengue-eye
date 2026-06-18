import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;

import '../../../../../core/service/network/rest_client.dart';
import '../model/campaign_models.dart';

class CampaignsRepository {
  CampaignsRepository(this._restClient);

  final RestClient _restClient;

  Future<CampaignsPage?> fetchPublicCampaigns({
    String sort = 'newest',
    int? limit,
    int? offset,
  }) async {
    final response = await _restClient.fetchPublicCampaigns(
      sort: sort,
      limit: limit,
      offset: offset,
    );
    if (response.data is Map<String, dynamic>) {
      return CampaignsPage.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<CampaignsPage?> fetchMyCampaignsList({
    int? limit,
    int? offset,
    String? status,
  }) async {
    final response = await _restClient.fetchMyCampaignsList(
      limit: limit,
      offset: offset,
      status: status,
    );
    if (response.data is Map<String, dynamic>) {
      return CampaignsPage.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<CampaignModel?> fetchDetail(String campaignId) async {
    final response = await _restClient.fetchCampaignDetail(campaignId);
    if (response.data is Map<String, dynamic>) {
      return CampaignModel.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<CampaignModel?> createCampaign(Map<String, dynamic> body) async {
    final response = await _restClient.createCampaign(body);
    if (response.data is Map<String, dynamic>) {
      return CampaignModel.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<CampaignModel?> createFromAiSuggestion(String suggestionId) async {
    final response =
        await _restClient.createCampaignFromAiSuggestion(suggestionId);
    if (response.data is Map<String, dynamic>) {
      return CampaignModel.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> fetchCampaignSuggestions({
    int? limit,
  }) async {
    final response =
        await _restClient.fetchCampaignsAiSuggested(limit: limit);
    final data = response.data;
    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .toList(growable: false);
    }
    if (data is Map<String, dynamic> && data['items'] is List) {
      return (data['items'] as List)
          .whereType<Map<String, dynamic>>()
          .toList(growable: false);
    }
    return const <Map<String, dynamic>>[];
  }

  Future<bool> requestJoin(String campaignId, String message) async {
    try {
      final response =
          await _restClient.requestJoinCampaign(campaignId, {'message': message});
      return response.response.statusCode == 200 ||
          response.response.statusCode == 201;
    } on DioException {
      return false;
    }
  }

  Future<CampaignPhoto?> uploadPhoto({
    required String campaignId,
    required File imageFile,
    required String photoType,
    String? caption,
    String? takenAt,
  }) async {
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
      'photo_type': photoType,
      if (caption != null && caption.isNotEmpty) 'caption': caption,
      if (takenAt != null && takenAt.isNotEmpty) 'taken_at': takenAt,
    });

    final response = await _restClient.uploadCampaignPhoto(campaignId, form);
    if (response.data is Map<String, dynamic>) {
      return CampaignPhoto.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<List<CampaignPhoto>> fetchPhotos(
    String campaignId, {
    int? limit,
    String? cursor,
  }) async {
    final response = await _restClient.fetchCampaignPhotos(
      campaignId,
      limit: limit,
      cursor: cursor,
    );
    final data = response.data;
    final list = data is List
        ? data
        : (data is Map<String, dynamic> && data['items'] is List
            ? data['items'] as List
            : const <dynamic>[]);
    return list
        .whereType<Map<String, dynamic>>()
        .map(CampaignPhoto.fromJson)
        .toList();
  }

  Future<List<CampaignTask>> fetchTasks(String campaignId) async {
    final response = await _restClient.fetchCampaignTasks(campaignId);
    final data = response.data;
    final list = data is List
        ? data
        : (data is Map<String, dynamic> && data['items'] is List
            ? data['items'] as List
            : const <dynamic>[]);
    return list
        .whereType<Map<String, dynamic>>()
        .map(CampaignTask.fromJson)
        .toList();
  }

  Future<CampaignTask?> createTask(
    String campaignId,
    Map<String, dynamic> body,
  ) async {
    final response = await _restClient.createCampaignTask(campaignId, body);
    if (response.data is Map<String, dynamic>) {
      return CampaignTask.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<bool> completeTask(String campaignId, String taskId) async {
    try {
      final response =
          await _restClient.completeCampaignTask(campaignId, taskId);
      return response.response.statusCode == 200 ||
          response.response.statusCode == 201;
    } on DioException {
      return false;
    }
  }

  Future<MyCampaignsBundle?> fetchMyCampaignsBundle() async {
    final response = await _restClient.fetchMyCampaigns();
    if (response.data is Map<String, dynamic>) {
      return MyCampaignsBundle.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }
}
