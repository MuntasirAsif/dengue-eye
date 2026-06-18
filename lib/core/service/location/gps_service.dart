import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../geo/ward_lookup.dart';

class GpsFix {
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final DateTime timestamp;
  final String? wardNo;
  final String? wardName;
  final String? displayLocation;

  const GpsFix({
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.timestamp,
    this.wardNo,
    this.wardName,
    this.displayLocation,
  });

  GpsFix copyWith({
    String? wardNo,
    String? wardName,
    String? displayLocation,
  }) {
    return GpsFix(
      latitude: latitude,
      longitude: longitude,
      accuracyMeters: accuracyMeters,
      timestamp: timestamp,
      wardNo: wardNo ?? this.wardNo,
      wardName: wardName ?? this.wardName,
      displayLocation: displayLocation ?? this.displayLocation,
    );
  }
}

enum GpsFailureReason {
  serviceOff,
  permissionDenied,
  permissionDeniedForever,
  timeout,
  unknown,
}

class GpsResult {
  final GpsFix? fix;
  final GpsFailureReason? failure;

  const GpsResult.success(this.fix) : failure = null;
  const GpsResult.failure(this.failure) : fix = null;

  bool get ok => fix != null;
}

class GpsService {
  GpsService({WardLookup? wardLookup}) : _wardLookup = wardLookup;

  WardLookup? _wardLookup;

  void setWardLookup(WardLookup lookup) {
    _wardLookup = lookup;
  }
  Future<bool> isServiceEnabled() async {
    return Geolocator.isLocationServiceEnabled();
  }

  Future<bool> requestPermission() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      return false;
    }
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  Future<LocationPermission> currentPermission() async {
    return Geolocator.checkPermission();
  }

  Future<bool> openLocationSettings() {
    return Geolocator.openLocationSettings();
  }

  Future<bool> openAppSettings() {
    return Geolocator.openAppSettings();
  }

  Future<GpsResult> getCurrentFix() async {
    if (!await isServiceEnabled()) {
      return const GpsResult.failure(GpsFailureReason.serviceOff);
    }

    final permission = await currentPermission();
    if (permission == LocationPermission.deniedForever) {
      return const GpsResult.failure(GpsFailureReason.permissionDeniedForever);
    }
    if (permission == LocationPermission.denied) {
      final granted = await requestPermission();
      if (!granted) {
        return const GpsResult.failure(GpsFailureReason.permissionDenied);
      }
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      final fix = GpsFix(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracyMeters: position.accuracy,
        timestamp: DateTime.fromMillisecondsSinceEpoch(
          position.timestamp.millisecondsSinceEpoch,
        ),
      );
      final ward = _wardLookup?.findAt(
        LatLng(position.latitude, position.longitude),
      );
      return GpsResult.success(
        ward == null
            ? fix
            : fix.copyWith(
                wardNo: ward.wardNo,
                wardName: ward.wardName,
                displayLocation: ward.areaName ?? ward.wardName,
              ),
      );
    } catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('timeout') || msg.contains('time limit')) {
        return const GpsResult.failure(GpsFailureReason.timeout);
      }
      return const GpsResult.failure(GpsFailureReason.unknown);
    }
  }
}
