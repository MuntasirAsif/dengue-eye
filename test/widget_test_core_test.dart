import 'package:dengue_eye/core/const/image.dart';
import 'package:dengue_eye/core/service/network/backend_error.dart';
import 'package:dengue_eye/core/service/network/media_url_resolver.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppImage', () {
    test('profile image asset path is configured', () {
      expect(AppImage.profileImage, 'assets/images/profile_image.png');
    });
  });

  group('MediaUrlResolver', () {
    test('absolute URLs pass through unchanged', () {
      const url = 'https://dengue-api.sabbirrahman.com/static/uploads/x.jpg';
      expect(MediaUrlResolver.resolve(url), url);
    });

    test('relative paths get prefixed with the media base', () {
      const path = '/static/uploads/x.jpg';
      expect(
        MediaUrlResolver.resolve(path),
        'https://dengue-api.sabbirrahman.com/static/uploads/x.jpg',
      );
    });

    test('null and empty inputs resolve to null', () {
      expect(MediaUrlResolver.resolve(null), isNull);
      expect(MediaUrlResolver.resolve(''), isNull);
    });
  });

  group('BackendError', () {
    test('reads a JSON `message` field from a Dio response', () {
      final err = DioException(
        requestOptions: RequestOptions(path: '/x'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/x'),
          statusCode: 422,
          data: {'message': 'phone is required'},
        ),
        type: DioExceptionType.badResponse,
      );
      final parsed = BackendError.fromException(err);
      expect(parsed.statusCode, 422);
      expect(parsed.message, 'phone is required');
    });

    test('falls back to a friendly status message when no payload body', () {
      final err = DioException(
        requestOptions: RequestOptions(path: '/x'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/x'),
          statusCode: 401,
        ),
        type: DioExceptionType.badResponse,
      );
      final parsed = BackendError.fromException(err);
      expect(parsed.statusCode, 401);
      expect(parsed.message, contains('sign in'));
    });

    test('connection timeouts map to a retry-friendly message', () {
      final err = DioException(
        requestOptions: RequestOptions(path: '/x'),
        type: DioExceptionType.connectionTimeout,
      );
      final parsed = BackendError.fromException(err);
      expect(parsed.message, contains('try again'));
    });
  });
}
