import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;

import '../../../../../core/service/network/rest_client.dart';
import '../model/report_models.dart';

class ReportRepository {
  ReportRepository(this._restClient);

  final RestClient _restClient;

  Future<ReportUploadResponse?> uploadImage({
    required File imageFile,
    required double lat,
    required double lng,
    required String idempotencyKey,
    String? annotation,
    String? reporterName,
    String? reporterPhone,
    String source = 'mobile_app',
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
      'lat': lat.toString(),
      'lng': lng.toString(),
      if (annotation != null && annotation.isNotEmpty)
        'annotation': annotation,
      if (reporterName != null && reporterName.isNotEmpty)
        'reporter_name': reporterName,
      if (reporterPhone != null && reporterPhone.isNotEmpty)
        'reporter_phone': reporterPhone,
      'source': source,
    });

    final response = await _restClient.uploadReport(form, idempotencyKey);
    if (response.response.statusCode == 200 ||
        response.response.statusCode == 201) {
      if (response.data is Map<String, dynamic>) {
        return ReportUploadResponse.fromJson(
          response.data as Map<String, dynamic>,
        );
      }
    }
    return null;
  }

  Future<ReportStatusModel?> fetchStatus(String reportId) async {
    final response = await _restClient.fetchReportStatus(reportId);
    if (response.data is Map<String, dynamic>) {
      return ReportStatusModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    return null;
  }

  Future<ReportDetailModel?> fetchDetail(String reportId) async {
    final response = await _restClient.fetchReportDetail(reportId);
    if (response.data is Map<String, dynamic>) {
      return ReportDetailModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    return null;
  }

  Future<NearbyReportSummary?> fetchNearby(
    String reportId, {
    double radius = 500,
    int limit = 25,
  }) async {
    final response = await _restClient.fetchNearbyReports(
      reportId,
      radius: radius,
      limit: limit,
    );
    if (response.data is Map<String, dynamic>) {
      return NearbyReportSummary.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    return null;
  }

  Future<bool> notifyNearby(String reportId) async {
    final response = await _restClient.notifyNearby(reportId);
    return response.response.statusCode == 200 ||
        response.response.statusCode == 201;
  }

  Future<bool> shareToOperationsFeed(String reportId) async {
    final response = await _restClient.shareToOperationsFeed(reportId);
    return response.response.statusCode == 200 ||
        response.response.statusCode == 201;
  }

  Future<MyReportsPage> fetchMyReports({
    int? limit,
    int? offset,
    String? status,
    String? riskTier,
  }) async {
    final response = await _restClient.fetchMyReports(
      limit: limit,
      offset: offset,
      status: status,
      riskTier: riskTier,
    );
    if (response.data is Map<String, dynamic>) {
      return MyReportsPage.fromJson(response.data as Map<String, dynamic>);
    }
    return const MyReportsPage();
  }
}
