import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../providers/navigator_key_provider.dart' show navigatorKeyProvider;
import '../cache/cache_service.dart';
import '../cache/secure_token_store.dart';
import 'endpoints.dart';
import 'interceptor/token_manager.dart';

class DioClient {
  static Dio getInstance(Ref ref) {
    final dio = Dio(
      BaseOptions(
        baseUrl: Endpoints.base,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      TokenManager(
        baseUrl: Endpoints.base,
        refreshTokenEndpoint: Endpoints.refreshToken,
        cacheService: ref.read(cacheServiceProvider),
        secureTokenStore: ref.read(secureTokenStoreProvider),
        navigatorKey: ref.read(navigatorKeyProvider),
        dio: dio,
      ),
      if (kDebugMode)
        PrettyDioLogger(
          requestHeader: false,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          error: true,
          compact: true,
          maxWidth: 120,
          enabled: kDebugMode,
          filter: (options, args) {
            // Don't log noisy uploads/bytes payloads.
            if (args.hasUint8ListData) return false;
            return true;
          },
        ),
    ]);

    return dio;
  }
}

final dioProvider = Provider<Dio>((ref) {
  return DioClient.getInstance(ref);
});
