import '../../../../../core/service/network/rest_client.dart';
import '../model/map_models.dart';

class MapRepository {
  MapRepository(this._restClient);

  final RestClient _restClient;

  Future<MapReportsPage?> fetchReports({
    String? bbox,
    String? status,
    String? riskTier,
    int? daysBack,
    String? fromDate,
    int? limit,
    int? offset,
  }) async {
    final response = await _restClient.fetchMapReports(
      bbox: bbox,
      status: status,
      riskTier: riskTier,
      daysBack: daysBack,
      fromDate: fromDate,
      limit: limit,
      offset: offset,
    );
    if (response.data is Map<String, dynamic>) {
      return MapReportsPage.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<List<MapClusterFeature>> fetchClusters() async {
    final response = await _restClient.fetchMapClusters();
    if (response.data is Map<String, dynamic>) {
      final features = (response.data['features'] as List<dynamic>?) ?? [];
      return features
          .whereType<Map<String, dynamic>>()
          .map(MapClusterFeature.fromFeatureJson)
          .toList();
    }
    return const [];
  }

  Future<Map<String, dynamic>?> fetchForecastGeojson() async {
    final response = await _restClient.fetchForecastGeojson();
    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    }
    return null;
  }

  Future<ForecastSummary?> fetchForecastSummary() async {
    final response = await _restClient.fetchForecastSummary();
    if (response.data is Map<String, dynamic>) {
      return ForecastSummary.fromJson(response.data as Map<String, dynamic>);
    }
    return null;
  }

  Future<List<ForecastWard>> fetchForecastWards() async {
    final response = await _restClient.fetchForecastWards();
    final data = response.data;
    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(ForecastWard.fromJson)
          .toList();
    }
    if (data is Map<String, dynamic>) {
      final items = data['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(ForecastWard.fromJson)
            .toList();
      }
    }
    return const [];
  }
}
