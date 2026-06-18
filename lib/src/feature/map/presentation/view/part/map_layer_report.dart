part of '../map_screen.dart';

class _ReportLayerWidget extends StatelessWidget {
  const _ReportLayerWidget({
    required this.reportsAsync,
    required this.onTapReport,
  });

  final AsyncValue<MapReportsPage?> reportsAsync;
  final ValueChanged<MapReportItem> onTapReport;

  @override
  Widget build(BuildContext context) {
    return reportsAsync.when(
      data: (page) {
        final markers = <Marker>[];
        final items = page?.items ?? const [];
        for (final r in items) {
          if (r.lat == null || r.lng == null) continue;
          final color = _riskColor(context, r.riskTier);
          markers.add(
            Marker(
              point: LatLng(r.lat!, r.lng!),
              width: 28.r,
              height: 28.r,
              child: GestureDetector(
                onTap: () => onTapReport(r),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withValues(alpha: 0.2),
                    border: Border.all(color: color, width: 2),
                  ),
                  child: Center(
                    child: Container(
                      width: 8.r,
                      height: 8.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }
        return MarkerLayer(markers: markers);
      },
      loading: () => const MarkerLayer(markers: []),
      error: (_, _) => const MarkerLayer(markers: []),
    );
  }
}
