import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/route_const.dart';
import '../../cache/cache_service.dart';
import '../../cache/secure_token_store.dart';

class TokenManager extends Interceptor {
  TokenManager({
    required this.baseUrl,
    required this.refreshTokenEndpoint,
    required this.cacheService,
    required this.secureTokenStore,
    required this.navigatorKey,
    required this.dio,
  });

  final String baseUrl;
  final String refreshTokenEndpoint;
  final CacheService cacheService;
  final SecureTokenStore secureTokenStore;
  final GlobalKey<NavigatorState> navigatorKey;
  final Dio dio;

  bool _isRefreshing = false;
  final List<_QueuedRequest> _queue = [];

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final skipAuth = options.extra['skipAuth'] == true;
    if (!skipAuth) {
      final accessToken = await secureTokenStore.getAccessToken();
      if (accessToken != null && accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;
    final options = err.requestOptions;

    if (_shouldHandleError(statusCode, options)) {
      await _handleUnauthorizedError(err, handler);
      return;
    }

    handler.next(err);
  }

  bool _shouldHandleError(int? statusCode, RequestOptions options) {
    final path = options.path;
    final isAuthEndpoint = path.contains('/auth/login') ||
        path.contains('/auth/register') ||
        path.contains('/auth/refresh') ||
        path.contains('/auth/forgot-password') ||
        path.contains('/auth/reset-password') ||
        path.contains('/auth/google');
    return statusCode == 401 &&
        options.extra['retry'] != true &&
        !isAuthEndpoint;
  }

  Future<void> _handleUnauthorizedError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (_isRefreshing) {
      _queue.add(_QueuedRequest(options: err.requestOptions, handler: handler));
      return;
    }

    _isRefreshing = true;

    try {
      final newToken = await _refreshAccessToken();
      await _retryFailedRequest(err.requestOptions, handler, newToken);
      await _retryQueuedRequests(newToken);
    } catch (e) {
      await _handleRefreshFailure(err, handler);
    } finally {
      _isRefreshing = false;
      _queue.clear();
    }
  }

  Future<String> _refreshAccessToken() async {
    final refreshToken = await secureTokenStore.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      throw DioException(
        requestOptions: RequestOptions(),
        error: 'No refresh token available',
      );
    }

    final refreshResp = await dio.fetch(
      RequestOptions(
        baseUrl: baseUrl,
        path: refreshTokenEndpoint,
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        data: {'refresh_token': refreshToken},
      ),
    );

    if (refreshResp.statusCode != 200) {
      throw DioException(
        requestOptions: RequestOptions(),
        error:
            'Refresh token request failed with status: '
            '${refreshResp.statusCode}',
      );
    }

    final data = refreshResp.data;
    final newToken = (data is Map && data['access_token'] != null)
        ? data['access_token'].toString()
        : (data is Map && data['accessToken'] != null
            ? data['accessToken'].toString()
            : null);

    if (newToken == null) {
      throw DioException(
        requestOptions: RequestOptions(),
        error: 'Refresh response missing access_token',
      );
    }

    await secureTokenStore.setAccessToken(newToken);
    return newToken;
  }

  Future<void> _retryFailedRequest(
    RequestOptions options,
    ErrorInterceptorHandler handler,
    String newToken,
  ) async {
    options.headers['Authorization'] = 'Bearer $newToken';
    options.extra['retry'] = true;

    final retryResponse = await dio.fetch(options);
    handler.resolve(retryResponse);
  }

  Future<void> _retryQueuedRequests(String newToken) async {
    for (final queuedRequest in _queue) {
      try {
        await _retryFailedRequest(
          queuedRequest.options,
          queuedRequest.handler,
          newToken,
        );
      } on DioException catch (e) {
        queuedRequest.handler.reject(e);
      }
    }
  }

  Future<void> _handleRefreshFailure(
    DioException originalError,
    ErrorInterceptorHandler handler,
  ) async {
    await _removeTokens();
    _navigateToLoginScreen();
    handler.reject(originalError);
  }

  Future<void> _removeTokens() async {
    await secureTokenStore.clear();
    await cacheService.save(CacheKey.isLoggedIn, false);
  }

  void _navigateToLoginScreen() {
    if (navigatorKey.currentState?.mounted == true) {
      navigatorKey.currentState?.context.go(RouteConst.login);
    }
  }
}

class _QueuedRequest {
  const _QueuedRequest({required this.options, required this.handler});

  final RequestOptions options;
  final ErrorInterceptorHandler handler;
}
