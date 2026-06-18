part of '../map_screen.dart';

class _MapFilters {
  final String? riskTier;
  final int daysBack;
  final _Bbox? bbox;
  const _MapFilters({this.riskTier, this.daysBack = 7, this.bbox});

  @override
  bool operator ==(Object other) =>
      other is _MapFilters &&
      other.riskTier == riskTier &&
      other.daysBack == daysBack &&
      other.bbox == bbox;

  @override
  int get hashCode => Object.hash(riskTier, daysBack, bbox);
}

class _Bbox {
  final double minLng;
  final double minLat;
  final double maxLng;
  final double maxLat;
  const _Bbox({
    required this.minLng,
    required this.minLat,
    required this.maxLng,
    required this.maxLat,
  });

  @override
  bool operator ==(Object other) =>
      other is _Bbox &&
      other.minLng == minLng &&
      other.minLat == minLat &&
      other.maxLng == maxLng &&
      other.maxLat == maxLat;

  @override
  int get hashCode => Object.hash(minLng, minLat, maxLng, maxLat);
}
