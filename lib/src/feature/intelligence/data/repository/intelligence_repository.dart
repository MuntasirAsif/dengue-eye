import '../../../../../core/service/network/rest_client.dart';
import '../model/intelligence_models.dart';

class IntelligenceRepository {
  IntelligenceRepository(this._restClient);

  final RestClient _restClient;

  Future<AnalysisAudioItem?> fetchLatestAnalysisAudio() async {
    final response = await _restClient.fetchAnalysisAudioLatest();
    if (response.data is Map<String, dynamic>) {
      final data = response.data as Map<String, dynamic>;
      final item = data['item'];
      if (item is Map<String, dynamic>) {
        return AnalysisAudioItem.fromJson(item);
      }
    }
    return null;
  }

  Future<List<NewsItem>> fetchNews({int limit = 20}) async {
    final response = await _restClient.fetchNews(limit: limit);
    if (response.data is Map<String, dynamic>) {
      final raw = (response.data as Map<String, dynamic>)['items'];
      if (raw is List) {
        return raw
            .whereType<Map<String, dynamic>>()
            .map(NewsItem.fromJson)
            .toList();
      }
    }
    return const [];
  }

  Future<List<AlertItem>> fetchAlerts() async {
    final response = await _restClient.fetchAlerts();
    if (response.data is Map<String, dynamic>) {
      final raw = (response.data as Map<String, dynamic>)['items'];
      if (raw is List) {
        return raw
            .whereType<Map<String, dynamic>>()
            .map(AlertItem.fromJson)
            .toList();
      }
    }
    return const [];
  }

  Future<List<CampaignSuggestion>> fetchCampaignSuggestions({
    int limit = 20,
  }) async {
    final response = await _restClient.fetchCampaigns(limit: limit);
    if (response.data is Map<String, dynamic>) {
      final raw = (response.data as Map<String, dynamic>)['items'];
      if (raw is List) {
        return raw
            .whereType<Map<String, dynamic>>()
            .map(CampaignSuggestion.fromJson)
            .toList();
      }
    }
    return const [];
  }

  Future<List<CampaignSuggestion>> fetchAiSuggestedCampaigns({
    int limit = 20,
  }) async {
    final response = await _restClient.fetchCampaignsAiSuggested(limit: limit);
    if (response.data is Map<String, dynamic>) {
      final raw = (response.data as Map<String, dynamic>)['items'];
      if (raw is List) {
        return raw
            .whereType<Map<String, dynamic>>()
            .map(CampaignSuggestion.fromJson)
            .toList();
      }
    }
    return const [];
  }
}
