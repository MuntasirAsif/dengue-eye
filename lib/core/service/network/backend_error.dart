import 'package:dio/dio.dart';

class BackendError {
  final int? statusCode;
  final String message;
  final String? code;
  final dynamic raw;

  const BackendError({
    this.statusCode,
    required this.message,
    this.code,
    this.raw,
  });

  factory BackendError.fromException(Object e) {
    if (e is DioException) {
      final response = e.response;
      final data = response?.data;
      if (data is Map<String, dynamic>) {
        final msg = data['message']?.toString() ??
            data['detail']?.toString() ??
            data['error']?.toString();
        if (msg != null && msg.isNotEmpty) {
          return BackendError(
            statusCode: response?.statusCode,
            message: msg,
            code: data['code']?.toString(),
            raw: data,
          );
        }
      }
      if (response?.statusCode != null) {
        return BackendError(
          statusCode: response!.statusCode,
          message: _statusMessage(response.statusCode!, e.message),
        );
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return const BackendError(
            message: 'The server is taking too long to respond. Please try again.',
          );
        case DioExceptionType.connectionError:
          return const BackendError(
            message:
                'Cannot reach the server. Check your internet connection and try again.',
          );
        case DioExceptionType.cancel:
          return const BackendError(message: 'Request was cancelled.');
        case DioExceptionType.badCertificate:
          return const BackendError(
            message: 'A secure connection could not be established.',
          );
        case DioExceptionType.unknown:
          return BackendError(
            message: e.message ?? 'An unexpected error occurred.',
          );
        case DioExceptionType.badResponse:
          return BackendError(
            statusCode: response?.statusCode,
            message: response?.statusMessage ?? 'Server error.',
          );
      }
    }
    return BackendError(message: e.toString());
  }

  static String _statusMessage(int code, String? fallback) {
    switch (code) {
      case 400:
        return 'The request was invalid. Please check your input.';
      case 401:
        return 'You need to sign in to continue.';
      case 403:
        return 'You don’t have permission to perform this action.';
      case 404:
        return 'The requested resource was not found.';
      case 409:
        return 'This action conflicts with an existing record.';
      case 413:
        return 'The file is too large to upload.';
      case 422:
        return 'Some fields are invalid. Please review and try again.';
      case 429:
        return 'Too many requests. Please wait a moment and try again.';
      case 500:
      case 502:
      case 503:
      case 504:
        return 'The server is having trouble right now. Please try again shortly.';
      default:
        return fallback ?? 'Server error ($code).';
    }
  }
}
