part of '../report_view_model.dart';

final _gpsServiceProvider = Provider<GpsService>((ref) {
  final service = GpsService();
  ref.listen<AsyncValue<WardLookup>>(wardLookupProvider, (_, next) {
    next.whenData(service.setWardLookup);
  });
  ref.read(wardLookupProvider).whenData(service.setWardLookup);
  return service;
});

final reportViewModelProvider =
    StateNotifierProvider<ReportViewModel, ReportSubmissionState>((ref) {
  return ReportViewModel(ref);
});

final currentUserIdProvider = Provider<String?>((ref) {
  final cache = ref.watch(cacheServiceProvider);
  return cache.get<String>(CacheKey.userId);
});
