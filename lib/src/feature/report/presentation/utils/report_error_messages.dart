import 'package:dio/dio.dart';

import '../../../../../core/service/location/gps_service.dart';

class ReportErrorMessages {
  static String forSubmit(Object? error) {
    if (error is DioException) {
      return forDio(error);
    }
    final raw = error?.toString() ?? 'Unknown error';
    if (raw.isEmpty || raw == 'null') {
      return 'Something went wrong. Please try again.';
    }
    return raw;
  }

  static String forDio(DioException e) {
    final status = e.response?.statusCode;
    final data = e.response?.data;

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return 'The server is taking too long to respond. Check your internet and try again.';
    }
    if (e.type == DioExceptionType.connectionError) {
      return 'No internet connection. Check your network and try again.';
    }

    if (status == 409) {
      return 'This report was already sent. Start fresh by picking a new photo.';
    }
    if (status == 413) {
      return 'The photo is too large. Try a smaller image (under 8 MB).';
    }
    if (status == 415) {
      return 'That file type is not supported. Please use a JPEG, PNG, or WebP image.';
    }

    if (data is Map<String, dynamic>) {
      final reason = data['reason']?.toString();
      final detail = data['detail'];
      if (reason != null && reason.isNotEmpty) {
        return forReason(reason);
      }
      if (detail is List && detail.isNotEmpty) {
        return forDetail(detail.first.toString());
      }
      if (detail is String && detail.isNotEmpty) {
        return forDetail(detail);
      }
    }

    if (status != null && status >= 500) {
      return 'The server is having trouble. Please try again in a moment.';
    }
    return 'Could not send the report. Please try again.';
  }

  static String forReason(String reason) {
    return switch (reason) {
      'image_too_blurry' =>
        'The photo is too blurry. Hold the phone steady and retake it.',
      'image_too_dark' =>
        'The photo is too dark. Try again with better lighting.',
      'invalid_file_type' =>
        'That file type is not supported. Use a JPEG, PNG, or WebP image.',
      'invalid_file_size' =>
        'The photo is too large. Try a smaller image (under 8 MB).',
      'invalid_latitude' ||
      'invalid_longitude' =>
        'Location is missing or invalid. Turn on GPS and try again.',
      'no_image' =>
        'A photo is required. Tap the camera button to add one.',
      'rate_limited' =>
        'You are sending reports too quickly. Please wait a moment.',
      'unauthorized' =>
        'Your session has expired. Please sign in again.',
      _ => _humanize(reason),
    };
  }

  static String forDetail(String detail) {
    final lower = detail.toLowerCase();
    if (lower.contains('latitude') || lower.contains('longitude')) {
      return 'Location is missing or invalid. Turn on GPS and try again.';
    }
    if (lower.contains('image')) {
      return 'There is a problem with the photo. Try a different one.';
    }
    if (lower.contains('idempot')) {
      return 'This report was already sent. Start fresh by picking a new photo.';
    }
    return detail;
  }

  static String forGpsFailure(GpsFailureReason reason) {
    return switch (reason) {
      GpsFailureReason.serviceOff =>
        'Location services are off. Turn on Location in your phone settings to continue.',
      GpsFailureReason.permissionDenied =>
        'DengueEye needs your location to submit a report. Tap "Try again" to allow it.',
      GpsFailureReason.permissionDeniedForever =>
        'Location access is blocked. Open Settings and allow location for DengueEye.',
      GpsFailureReason.timeout =>
        'Could not get a GPS fix in time. Move to an open area and try again.',
      GpsFailureReason.unknown =>
        'Could not read your location. Try again in a moment.',
    };
  }

  static String forGpsAccuracy(double accuracyMeters) {
    if (accuracyMeters <= 15) return 'Very precise — within ${accuracyMeters.round()} m';
    if (accuracyMeters <= 50) return 'Precise — within ${accuracyMeters.round()} m';
    if (accuracyMeters <= 150) return 'Approximate — within ${accuracyMeters.round()} m';
    return 'Rough — within ${accuracyMeters.round()} m. Try again outdoors for better accuracy.';
  }

  static String forRejectionReason(String? reason) {
    if (reason == null || reason.isEmpty) {
      return 'The report was not accepted. Please review and try again.';
    }
    final lower = reason.toLowerCase();
    if (lower.contains('blur')) {
      return 'The photo was too blurry to analyze. Retake it with a steadier hand.';
    }
    if (lower.contains('dark') || lower.contains('light')) {
      return 'The lighting was not good enough. Try again in daylight or brighter conditions.';
    }
    if (lower.contains('no_image') || lower.contains('no image')) {
      return 'A photo is required. Add one and try again.';
    }
    if (lower.contains('invalid_file')) {
      return 'That file type is not supported. Use a JPEG, PNG, or WebP image.';
    }
    return _humanize(reason);
  }

  static String _humanize(String s) {
    return s
        .replaceAll('_', ' ')
        .replaceAllMapped(RegExp(r'([a-z])([A-Z])'), (m) => '${m[1]} ${m[2]}')
        .toLowerCase();
  }
}
