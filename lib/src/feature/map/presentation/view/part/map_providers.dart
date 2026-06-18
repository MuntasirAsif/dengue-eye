part of '../map_screen.dart';

final _mapGpsServiceProvider = Provider<GpsService>((ref) => GpsService());

final _mapReportsProvider = FutureProvider.family
    .autoDispose<MapReportsPage?, _MapFilters>((ref, filters) async {
      final repo = ref.watch(mapRepositoryProvider);
      return repo.fetchReports(
        status: 'completed',
        riskTier: filters.riskTier,
        daysBack: filters.daysBack,
        bbox: filters.bbox == null
            ? null
            : '${filters.bbox!.minLng},${filters.bbox!.minLat},'
                  '${filters.bbox!.maxLng},${filters.bbox!.maxLat}',
        limit: 200,
      );
    });

final _mapClustersProvider =
    FutureProvider.autoDispose<List<MapClusterFeature>>((ref) async {
      final repo = ref.watch(mapRepositoryProvider);
      return repo.fetchClusters();
    });

final _forecastSummaryProvider = FutureProvider.autoDispose<ForecastSummary?>((
  ref,
) async {
  final repo = ref.watch(mapRepositoryProvider);
  return repo.fetchForecastSummary();
});

final _forecastWardsProvider = FutureProvider.autoDispose<List<ForecastWard>>((
  ref,
) async {
  final repo = ref.watch(mapRepositoryProvider);
  return repo.fetchForecastWards();
});


