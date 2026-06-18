import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../../core/service/network/rest_client.dart';
import '../../domain/repository/auth_repository.dart';
import '../model/auth_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final RestClient _restClient;

  AuthRepositoryImpl(this._restClient);

  AuthTokenResponse? _parseTokenResponse(HttpResponse<dynamic> response) {
    if (response.response.statusCode != null &&
        response.response.statusCode! >= 200 &&
        response.response.statusCode! < 300) {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        try {
          return AuthTokenResponse.fromJson(data);
        } catch (_) {
          return null;
        }
      }
    }
    return null;
  }

  @override
  Future<AuthTokenResponse?> login(Map<String, dynamic> request) async {
    final resp = await _restClient.login(request);
    return _parseTokenResponse(resp);
  }

  @override
  Future<AuthTokenResponse?> register(Map<String, dynamic> request) async {
    final resp = await _restClient.register(request);
    return _parseTokenResponse(resp);
  }

  @override
  Future<AuthTokenResponse?> loginWithGoogle(String idToken) async {
    final resp = await _restClient.loginWithGoogle({'id_token': idToken});
    return _parseTokenResponse(resp);
  }

  @override
  Future<AuthUserModel?> fetchMe() async {
    final resp = await _restClient.fetchMe();
    if (resp.response.statusCode != null &&
        resp.response.statusCode! >= 200 &&
        resp.response.statusCode! < 300 &&
        resp.data is Map<String, dynamic>) {
      try {
        return AuthUserModel.fromJson(resp.data as Map<String, dynamic>);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<AuthUserModel?> updateMe(Map<String, dynamic> body) async {
    final resp = await _restClient.updateMe(body);
    if (resp.response.statusCode != null &&
        resp.response.statusCode! >= 200 &&
        resp.response.statusCode! < 300 &&
        resp.data is Map<String, dynamic>) {
      try {
        return AuthUserModel.fromJson(resp.data as Map<String, dynamic>);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<bool> logout() async {
    try {
      final resp = await _restClient.logout();
      return resp.response.statusCode != null &&
          resp.response.statusCode! >= 200 &&
          resp.response.statusCode! < 300;
    } on DioException {
      return false;
    }
  }

  @override
  Future<AuthTokenResponse?> refreshToken(String refreshToken) async {
    final resp = await _restClient.refreshToken(
      {'refresh_token': refreshToken},
    );
    return _parseTokenResponse(resp);
  }

  @override
  Future<Map<String, dynamic>?> forgotPassword(
    Map<String, dynamic> request,
  ) async {
    try {
      final resp = await _restClient.forgotPassword(request);
      if (resp.data is Map<String, dynamic>) {
        return resp.data as Map<String, dynamic>;
      }
    } on DioException {
      return null;
    }
    return null;
  }

  @override
  Future<Map<String, dynamic>?> resetPassword(
    Map<String, dynamic> request,
  ) async {
    try {
      final resp = await _restClient.resetPassword(request);
      if (resp.data is Map<String, dynamic>) {
        return resp.data as Map<String, dynamic>;
      }
    } on DioException {
      return null;
    }
    return null;
  }
}
