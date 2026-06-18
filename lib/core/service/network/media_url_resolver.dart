import '../network/endpoints.dart';

/// Resolves media URLs returned by the backend.
///
/// The backend often returns relative paths like
/// `/audio/news/{id}_en.wav` or `/api/v1/reports/{id}/thumbnail`.
/// This helper turns them into absolute URLs against the production host.
class MediaUrlResolver {
  MediaUrlResolver._();

  static String? resolve(String? pathOrUrl) {
    if (pathOrUrl == null || pathOrUrl.isEmpty) return null;
    if (pathOrUrl.startsWith('http://') || pathOrUrl.startsWith('https://')) {
      return pathOrUrl;
    }
    if (pathOrUrl.startsWith('wss://') || pathOrUrl.startsWith('ws://')) {
      return pathOrUrl;
    }
    final clean = pathOrUrl.startsWith('/')
        ? pathOrUrl.substring(1)
        : pathOrUrl;
    return '${Endpoints.mediaBase}/$clean';
  }

  static String resolveOr(String? pathOrUrl, {String fallback = ''}) {
    return resolve(pathOrUrl) ?? fallback;
  }
}
