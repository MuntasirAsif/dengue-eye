import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'endpoints.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: Endpoints.base)
abstract class RestClient {
  factory RestClient(Dio dio, {String? baseUrl, ParseErrorLogger errorLogger}) =
      _RestClient;

  // ----- Auth -----

  @POST(Endpoints.register)
  Future<HttpResponse<dynamic>> register(@Body() Map<String, dynamic> request);

  @POST(Endpoints.login)
  Future<HttpResponse<dynamic>> login(@Body() Map<String, dynamic> request);

  @POST(Endpoints.loginGoogle)
  Future<HttpResponse<dynamic>> loginWithGoogle(
    @Body() Map<String, dynamic> request,
  );

  @POST(Endpoints.refreshToken)
  Future<HttpResponse<dynamic>> refreshToken(
    @Body() Map<String, dynamic> request,
  );

  @POST(Endpoints.logout)
  Future<HttpResponse<dynamic>> logout();

  @GET(Endpoints.me)
  Future<HttpResponse<dynamic>> fetchMe();

  @PATCH(Endpoints.me)
  Future<HttpResponse<dynamic>> updateMe(
    @Body() Map<String, dynamic> request,
  );

  @POST(Endpoints.forgotPassword)
  Future<HttpResponse<dynamic>> forgotPassword(
    @Body() Map<String, dynamic> request,
  );

  @POST(Endpoints.resetPassword)
  Future<HttpResponse<dynamic>> resetPassword(
    @Body() Map<String, dynamic> request,
  );

  // ----- Reports -----

  @POST(Endpoints.reportUpload)
  Future<HttpResponse<dynamic>> uploadReport(
    @Body() FormData form,
    @Header('Idempotency-Key') String idempotencyKey,
  );

  @POST(Endpoints.reportCreate)
  Future<HttpResponse<dynamic>> createReportNoImage(
    @Body() Map<String, dynamic> body,
    @Header('Idempotency-Key') String idempotencyKey,
  );

  @GET('/reports/{id}/status')
  Future<HttpResponse<dynamic>> fetchReportStatus(@Path('id') String id);

  @GET('/reports/{id}')
  Future<HttpResponse<dynamic>> fetchReportDetail(@Path('id') String id);

  @GET('/reports/{id}/nearby')
  Future<HttpResponse<dynamic>> fetchNearbyReports(
    @Path('id') String id, {
    @Query('radius') double? radius,
    @Query('limit') int? limit,
  });

  @POST('/reports/{id}/notify-nearby')
  Future<HttpResponse<dynamic>> notifyNearby(@Path('id') String id);

  @POST('/reports/{id}/share-to-operations-feed')
  Future<HttpResponse<dynamic>> shareToOperationsFeed(
    @Path('id') String id,
  );

  // ----- Map / Forecast -----

  @GET(Endpoints.mapReports)
  Future<HttpResponse<dynamic>> fetchMapReports({
    @Query('bbox') String? bbox,
    @Query('status') String? status,
    @Query('risk_tier') String? riskTier,
    @Query('days_back') int? daysBack,
    @Query('from_date') String? fromDate,
    @Query('limit') int? limit,
    @Query('offset') int? offset,
  });

  @GET(Endpoints.mapClusters)
  Future<HttpResponse<dynamic>> fetchMapClusters();

  @GET(Endpoints.forecastGeojson)
  Future<HttpResponse<dynamic>> fetchForecastGeojson();

  @GET(Endpoints.forecastSummary)
  Future<HttpResponse<dynamic>> fetchForecastSummary();

  @GET(Endpoints.forecastWards)
  Future<HttpResponse<dynamic>> fetchForecastWards();

  // ----- Intelligence -----

  @GET(Endpoints.analysisAudioLatest)
  Future<HttpResponse<dynamic>> fetchAnalysisAudioLatest();

  @GET(Endpoints.news)
  Future<HttpResponse<dynamic>> fetchNews({@Query('limit') int? limit});

  @GET(Endpoints.alerts)
  Future<HttpResponse<dynamic>> fetchAlerts();

  @GET(Endpoints.campaigns)
  Future<HttpResponse<dynamic>> fetchCampaigns(
      {@Query('limit') int? limit});

  @GET(Endpoints.campaignsAiSuggested)
  Future<HttpResponse<dynamic>> fetchCampaignsAiSuggested(
      {@Query('limit') int? limit});

  // ----- Operational campaigns -----

  @GET(Endpoints.opsCampaignsPublic)
  Future<HttpResponse<dynamic>> fetchPublicCampaigns({
    @Query('sort') String? sort,
    @Query('limit') int? limit,
    @Query('offset') int? offset,
  });

  @GET(Endpoints.opsCampaigns)
  Future<HttpResponse<dynamic>> fetchMyCampaignsList({
    @Query('limit') int? limit,
    @Query('offset') int? offset,
    @Query('status') String? status,
  });

  @GET('/operations/campaigns/{id}')
  Future<HttpResponse<dynamic>> fetchCampaignDetail(@Path('id') String id);

  @POST(Endpoints.opsCampaigns)
  Future<HttpResponse<dynamic>> createCampaign(
      @Body() Map<String, dynamic> body);

  @POST('/operations/campaigns/from-ai-suggestion/{id}')
  Future<HttpResponse<dynamic>> createCampaignFromAiSuggestion(
      @Path('id') String suggestionId);

  @POST('/operations/campaigns/{id}/join-request')
  Future<HttpResponse<dynamic>> requestJoinCampaign(
    @Path('id') String id,
    @Body() Map<String, dynamic> body,
  );

  @POST('/operations/campaigns/{id}/photos')
  Future<HttpResponse<dynamic>> uploadCampaignPhoto(
    @Path('id') String id,
    @Body() FormData form,
  );

  @GET('/operations/campaigns/{id}/photos')
  Future<HttpResponse<dynamic>> fetchCampaignPhotos(
    @Path('id') String id, {
    @Query('limit') int? limit,
    @Query('cursor') String? cursor,
  });

  @GET('/operations/campaigns/{id}/tasks')
  Future<HttpResponse<dynamic>> fetchCampaignTasks(@Path('id') String id);

  @POST('/operations/campaigns/{id}/tasks')
  Future<HttpResponse<dynamic>> createCampaignTask(
    @Path('id') String id,
    @Body() Map<String, dynamic> body,
  );

  @POST('/operations/campaigns/{id}/tasks/{taskId}/complete')
  Future<HttpResponse<dynamic>> completeCampaignTask(
    @Path('id') String id,
    @Path('taskId') String taskId,
  );

  // ----- Me -----

  @POST(Endpoints.myAvatar)
  Future<HttpResponse<dynamic>> uploadAvatar(@Body() FormData form);

  @GET(Endpoints.myReports)
  Future<HttpResponse<dynamic>> fetchMyReports({
    @Query('limit') int? limit,
    @Query('offset') int? offset,
    @Query('status') String? status,
    @Query('risk_tier') String? riskTier,
  });

  @GET(Endpoints.myActivity)
  Future<HttpResponse<dynamic>> fetchMyActivity({
    @Query('limit') int? limit,
    @Query('offset') int? offset,
  });

  @GET(Endpoints.myContributions)
  Future<HttpResponse<dynamic>> fetchMyContributions();

  @GET(Endpoints.myCampaigns)
  Future<HttpResponse<dynamic>> fetchMyCampaigns();
}
