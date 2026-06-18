import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

class WardFeature {
  const WardFeature({
    required this.wardNo,
    required this.wardName,
    required this.cityName,
    this.areaName,
    this.population,
    this.areaInHa,
    required this.polygon,
  });

  final String wardNo;
  final String wardName;
  final String cityName;
  final String? areaName;
  final double? population;
  final double? areaInHa;
  final List<LatLng> polygon;
}

class WardLookup {
  WardLookup._(this._features);

  @visibleForTesting
  factory WardLookup.fromFeatures(List<WardFeature> features) =>
      WardLookup._(features);

  final List<WardFeature> _features;

  static Future<WardLookup> load({String assetPath = _defaultAsset}) async {
    final raw = await rootBundle.loadString(assetPath);
    return WardLookup._(parseGeoJson(raw));
  }

  static const _defaultAsset = 'assets/map/DCC_clean.geojson';

  static const double _webMercatorRadius = 6378137.0;
  static const double _maxMercator = 20037508.342789244;

  static LatLng _toWgs84(num x, num y) {
    final dx = x.toDouble();
    final dy = y.toDouble();
    if (dx.abs() <= 180 && dy.abs() <= 90) {
      return LatLng(dy, dx);
    }
    if (dx.abs() > _maxMercator || dy.abs() > _maxMercator) {
      return LatLng(dy, dx);
    }
    final lng = (dx / _webMercatorRadius) * (180 / math.pi);
    final lat = (2 * math.atan(math.exp(dy / _webMercatorRadius)) - math.pi / 2) * (180 / math.pi);
    return LatLng(lat, lng);
  }

  static List<LatLng> _ringToPolygon(List ring) {
    return ring
        .whereType<List>()
        .where((c) => c.length >= 2)
        .map((c) => _toWgs84((c[0] as num), (c[1] as num)))
        .toList(growable: false);
  }

  static List<WardFeature> parseGeoJson(String raw) {
    final dynamic decoded;
    try {
      decoded = json.decode(raw);
    } catch (_) {
      return const [];
    }
    if (decoded is! Map || decoded['type'] != 'FeatureCollection') {
      return const [];
    }
    final features = decoded['features'];
    if (features is! List) return const [];
    return features
        .whereType<Map>()
        .expand(_parseFeature)
        .toList(growable: false);
  }

  static List<WardFeature> _parseFeature(Map feature) {
    final props = feature['properties'];
    final geom = feature['geometry'];
    if (props is! Map || geom is! Map) return [];

    final wardNo = _propString(props, [
      'Ward_No', 'ward_no', 'WARD_NO', 'wardNo', 'WardNo', 'ward_key',
    ]) ?? '';
    if (wardNo.isEmpty) return [];

    final wardName = _propString(props, [
      'ward_name', 'Ward_Name', 'WARD_NAME', 'wardName', 'WardName',
    ]) ?? wardNo;

    final cityName = _propString(props, [
      'City_Name', 'city_name', 'CITY_NAME', 'cityName', 'CityName',
    ]) ?? '';

    final areaName = _propString(props, [
      'Area_Name', 'area_name', 'AREA_NAME', 'areaName', 'AreaName',
    ]);

    final population = _propNum(props, ['Population', 'population']);
    final areaInHa = _propNum(props, ['Area_in_ha', 'area_in_ha']);

    final geomType = geom['type'];
    final coords = geom['coordinates'];
    if (coords is! List) return [];

    if (geomType == 'Polygon') {
      final polygon = _parsePolygonCoords(coords);
      if (polygon == null) return [];
      return [
        WardFeature(
          wardNo: wardNo,
          wardName: wardName,
          cityName: cityName,
          areaName: areaName,
          population: population,
          areaInHa: areaInHa,
          polygon: polygon,
        ),
      ];
    }

    if (geomType == 'MultiPolygon') {
      final result = <WardFeature>[];
      for (final polyCoords in coords.whereType<List>()) {
        final polygon = _parsePolygonCoords(polyCoords);
        if (polygon != null) {
          result.add(WardFeature(
            wardNo: wardNo,
            wardName: wardName,
            cityName: cityName,
            areaName: areaName,
            population: population,
            areaInHa: areaInHa,
            polygon: polygon,
          ));
        }
      }
      return result;
    }

    return [];
  }

  static List<LatLng>? _parsePolygonCoords(List coords) {
    if (coords.isEmpty) return null;
    final ring = coords.first;
    if (ring is! List) return null;
    final polygon = _ringToPolygon(ring);
    if (polygon.length < 3) return null;
    return polygon;
  }

  static double? _propNum(Map props, List<String> keys) {
    for (final key in keys) {
      final value = props[key];
      if (value is num) return value.toDouble();
    }
    return null;
  }

  static String? _propString(Map props, List<String> keys) {
    for (final key in keys) {
      final value = props[key];
      if (value != null) {
        return value.toString();
      }
    }
    return null;
  }

  WardFeature? findAt(LatLng point) {
    for (final f in _features) {
      if (_pointInPolygon(point, f.polygon)) return f;
    }
    return null;
  }

  WardFeature? findByWardNo(String wardNo) {
    for (final f in _features) {
      if (f.wardNo == wardNo) return f;
    }
    return null;
  }

  List<WardFeature> get all => List.unmodifiable(_features);

  static bool _pointInPolygon(LatLng point, List<LatLng> polygon) {
    final x = point.longitude;
    final y = point.latitude;
    var inside = false;
    var j = polygon.length - 1;
    for (var i = 0; i < polygon.length; i++) {
      final xi = polygon[i].longitude;
      final yi = polygon[i].latitude;
      final xj = polygon[j].longitude;
      final yj = polygon[j].latitude;
      final intersect = ((yi > y) != (yj > y)) &&
          (x < (xj - xi) * (y - yi) / ((yj - yi) == 0 ? 1e-12 : (yj - yi)) + xi);
      if (intersect) inside = !inside;
      j = i;
    }
    return inside;
  }
}

final wardLookupProvider = FutureProvider<WardLookup>((ref) async {
  return WardLookup.load();
});
