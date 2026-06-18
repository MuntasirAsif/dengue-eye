part of '../map_screen.dart';

class _UserLocationLayerWidget extends StatelessWidget {
  const _UserLocationLayerWidget({required this.userLocation});

  final LatLng? userLocation;

  @override
  Widget build(BuildContext context) {
    final loc = userLocation;
    if (loc == null) return const MarkerLayer(markers: []);
    return MarkerLayer(
      markers: [
        Marker(
          point: loc,
          width: 20.r,
          height: 20.r,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.color.userLocation.withValues(alpha: 0.25),
              border: Border.all(color: context.color.userLocation, width: 2),
            ),
            child: Center(
              child: Container(
                width: 8.r,
                height: 8.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.color.userLocation,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
