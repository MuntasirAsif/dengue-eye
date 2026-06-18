part of '../map_screen.dart';

class _ClusterLayerWidget extends StatelessWidget {
  const _ClusterLayerWidget({
    required this.clustersAsync,
    required this.onTapCluster,
  });

  final AsyncValue<List<MapClusterFeature>> clustersAsync;
  final ValueChanged<MapClusterFeature> onTapCluster;

  @override
  Widget build(BuildContext context) {
    return clustersAsync.when(
      data: (clusters) {
        final markers = <Marker>[];
        for (final c in clusters) {
          if (c.centroidLat == null || c.centroidLng == null) continue;
          final color = _riskColor(context, c.riskTier);
          markers.add(
            Marker(
              point: LatLng(c.centroidLat!, c.centroidLng!),
              width: 48.r,
              height: 48.r,
              child: GestureDetector(
                onTap: () => onTapCluster(c),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withValues(alpha: 0.18),
                    border: Border.all(color: color, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      c.reportCount.toString(),
                      style: TextStyle(
                        color: color,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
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
