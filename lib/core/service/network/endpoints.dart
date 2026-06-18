class Endpoints {
  static const String base = 'https://dengue-api.sabbirrahman.com/api/v1';
  static const String mediaBase = 'https://dengue-api.sabbirrahman.com';
  static const String wsBase = 'wss://dengue-api.sabbirrahman.com';

  /// Authentication
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String loginGoogle = '/auth/google';
  static const String refreshToken = '/auth/refresh';
  static const String me = '/auth/me';
  static const String logout = '/auth/logout';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  /// Reports
  static const String reportUpload = '/reports/upload';
  static const String reportCreate = '/reports';
  static const String myReports = '/me/reports';
  static const String myActivity = '/me/activity';
  static const String myContributions = '/me/contributions';
  static const String myCampaigns = '/me/campaigns';
  static const String myAvatar = '/me/avatar';

  /// Map & Forecast
  static const String mapReports = '/map/reports';
  static const String mapClusters = '/map/clusters';
  static const String forecastGeojson = '/forecast/geojson';
  static const String forecastSummary = '/forecast/summary';
  static const String forecastWards = '/forecast/wards';

  /// Intelligence
  static const String analysisAudioLatest = '/analysis-audio/latest';
  static const String news = '/news';
  static const String alerts = '/alerts';

  /// AI Campaign suggestions
  static const String campaigns = '/campaigns';
  static const String campaignsAiSuggested = '/campaigns/ai-suggested';

  /// Operational campaigns
  static const String opsCampaigns = '/operations/campaigns';
  static const String opsCampaignsPublic = '/operations/campaigns/public';

  /// Realtime
  static const String reportsWs = '/ws/reports';
}
