import 'package:dengue_eye/core/service/geo/ward_lookup.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

void main() {
  group('WardLookup', () {
    test('parseGeoJson returns the expected feature count', () {
      final features = WardLookup.parseGeoJson(sampleGeoJson);
      expect(features, hasLength(2));
      expect(features.first.wardNo, 'Ward No-1');
      expect(features.first.areaName, 'Lalbagh');
      expect(features.last.areaName, isNull);
    });

    test('parseGeoJson ignores non-Polygon features', () {
      const raw = '''
{
  "type": "FeatureCollection",
  "features": [
    {"type": "Feature", "properties": {}, "geometry": {"type": "Point", "coordinates": [0, 0]}}
  ]
}''';
      expect(WardLookup.parseGeoJson(raw), isEmpty);
    });

    test('parseGeoJson returns [] for malformed input', () {
      expect(WardLookup.parseGeoJson('not json'), isEmpty);
      expect(WardLookup.parseGeoJson('{"type": "Point"}'), isEmpty);
    });

    test('findAt returns the ward whose polygon contains the point', () {
      final lookup = _lookupFromSample();
      final inside = lookup.findAt(const LatLng(23.7170, 90.3720));
      expect(inside, isNotNull);
      expect(inside!.wardNo, 'Ward No-1');

      final outside = lookup.findAt(const LatLng(23.0, 90.0));
      expect(outside, isNull);
    });

    test('findByWardNo looks up by ward number', () {
      final lookup = _lookupFromSample();
      expect(lookup.findByWardNo('Ward No-2')?.wardNo, 'Ward No-2');
      expect(lookup.findByWardNo('Ward No-99'), isNull);
    });
  });
}

const sampleGeoJson = '''
{
  "type": "FeatureCollection",
  "features": [
    {
      "type": "Feature",
      "properties": {
        "ward_no": "Ward No-1",
        "ward_name": "Ward No-1",
        "city_name": "Dhaka",
        "area_name": "Lalbagh"
      },
      "geometry": {
        "type": "Polygon",
        "coordinates": [
          [
            [90.3650, 23.7100],
            [90.3800, 23.7100],
            [90.3800, 23.7250],
            [90.3650, 23.7250],
            [90.3650, 23.7100]
          ]
        ]
      }
    },
    {
      "type": "Feature",
      "properties": {
        "ward_no": "Ward No-2",
        "ward_name": "Ward No-2",
        "city_name": "Dhaka"
      },
      "geometry": {
        "type": "Polygon",
        "coordinates": [
          [
            [90.3800, 23.7100],
            [90.3950, 23.7100],
            [90.3950, 23.7250],
            [90.3800, 23.7250],
            [90.3800, 23.7100]
          ]
        ]
      }
    }
  ]
}''';

WardLookup _lookupFromSample() {
  return WardLookup.fromFeatures(WardLookup.parseGeoJson(sampleGeoJson));
}
