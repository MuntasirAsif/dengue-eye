part of '../map_screen.dart';

class _ForecastLayerWidget extends StatelessWidget {
  const _ForecastLayerWidget({
    required this.wardsAsync,
    required this.wardLookupAsync,
  });

  final AsyncValue<List<ForecastWard>> wardsAsync;
  final AsyncValue<WardLookup> wardLookupAsync;

  @override
  Widget build(BuildContext context) {
    final wards = wardsAsync.maybeWhen(
      data: (w) => w,
      orElse: () => const <ForecastWard>[],
    );
    final lookup = wardLookupAsync.maybeWhen(
      data: (l) => l,
      orElse: () => null,
    );
    if (lookup == null) return PolygonLayer(polygons: <Polygon<Object>>[]);
    final polys = <Polygon>[];
    for (final ward in wards) {
      final feature = _findFeature(lookup, ward.ward);
      if (feature == null) continue;
      final color = _riskColor(context, ward.riskTier);
      polys.add(
        Polygon(
          points: feature.polygon,
          color: color.withValues(alpha: 0.18),
          borderColor: color,
          borderStrokeWidth: 2,
          label: ward.ward ?? '',
          labelStyle: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      );
    }
    return PolygonLayer(polygons: polys);
  }
}
