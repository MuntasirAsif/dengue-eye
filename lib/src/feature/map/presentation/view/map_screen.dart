import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/geo/ward_lookup.dart';
import '../../../../../core/service/location/gps_service.dart';
import '../../../../../core/service/network/media_url_resolver.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/animations/screen_animations.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../data/model/map_models.dart';
import '../../domain/provider/map_repository_provider.dart';

part 'part/map_body.dart';
part 'part/map_bottom_card.dart';
part 'part/map_bottom_cluster.dart';
part 'part/map_bottom_helpers.dart';
part 'part/map_bottom_report.dart';
part 'part/map_bottom_summary.dart';
part 'part/map_filters.dart';
part 'part/map_header.dart';
part 'part/map_helpers.dart';
part 'part/map_layers.dart';
part 'part/map_layer_cluster.dart';
part 'part/map_layer_forecast.dart';
part 'part/map_layer_report.dart';
part 'part/map_layer_userloc.dart';
part 'part/map_layer_ward.dart';
part 'part/map_providers.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final MapController _mapController = MapController();
  String? _riskFilter;
  int _daysBack = 7;
  bool _showReports = true;
  bool _showClusters = true;
  bool _showForecast = true;
  bool _showWards = true;
  MapReportItem? _selectedReport;
  MapClusterFeature? _selectedCluster;
  WardFeature? _selectedWard;
  LatLng? _userLocation;
  _Bbox? _currentBbox;

  @override
  Widget build(BuildContext context) {
    ref.listen(wardLookupProvider, (_, next) {
      next.whenData((lookup) {
        if (_currentBbox != null) return;
        double minLat = double.infinity;
        double maxLat = double.negativeInfinity;
        double minLng = double.infinity;
        double maxLng = double.negativeInfinity;
        for (final f in lookup.all) {
          for (final p in f.polygon) {
            if (p.latitude < minLat) minLat = p.latitude;
            if (p.latitude > maxLat) maxLat = p.latitude;
            if (p.longitude < minLng) minLng = p.longitude;
            if (p.longitude > maxLng) maxLng = p.longitude;
          }
        }
        setState(() {
          _currentBbox = _Bbox(
            minLng: minLng,
            minLat: minLat,
            maxLng: maxLng,
            maxLat: maxLat,
          );
        });
      });
    });
    return Scaffold(
      body: SafeArea(
        child: _MapBody(
          mapController: _mapController,
          riskFilter: _riskFilter,
          daysBack: _daysBack,
          showReports: _showReports,
          showClusters: _showClusters,
          showForecast: _showForecast,
          showWards: _showWards,
          selectedReport: _selectedReport,
          selectedCluster: _selectedCluster,
          selectedWard: _selectedWard,
          userLocation: _userLocation,
          currentBbox: _currentBbox,
          onRiskFilter: (tier) => setState(() => _riskFilter = tier),
          onDaysBack: (days) => setState(() => _daysBack = days),
          onClearSelections: () => setState(() {
            _selectedReport = null;
            _selectedCluster = null;
            _selectedWard = null;
          }),
          onSelectReport: (r) => setState(() {
            _selectedReport = r;
            _selectedCluster = null;
            _selectedWard = null;
          }),
          onSelectCluster: (c) => setState(() {
            _selectedCluster = c;
            _selectedReport = null;
            _selectedWard = null;
          }),
          onSelectWard: (w) => setState(() {
            _selectedWard = w;
            _selectedReport = null;
            _selectedCluster = null;
          }),
          onToggleLayer: (key) {
            setState(() {
              if (key == 'reports') _showReports = !_showReports;
              if (key == 'clusters') _showClusters = !_showClusters;
              if (key == 'forecast') _showForecast = !_showForecast;
              if (key == 'wards') _showWards = !_showWards;
            });
          },
          onRecenter: () async {
            final user = _userLocation ?? await _fetchUserLocation();
            if (user != null) {
              _mapController.move(user, 14);
            } else {
              _mapController.move(const LatLng(23.7809, 90.3792), 13);
            }
          },
          onCloseBottomCard: () => setState(() {
            _selectedReport = null;
            _selectedCluster = null;
          }),
          onOpenDetail: _selectedReport != null
              ? () => context.push(
                    '${RouteConst.reportDetail}?id=${_selectedReport!.id}',
                  )
              : null,
          onLocateReport: _selectedReport?.lat != null &&
                  _selectedReport?.lng != null
              ? () {
                  _mapController.move(
                    LatLng(_selectedReport!.lat!, _selectedReport!.lng!),
                    16,
                  );
                  setState(() => _selectedReport = null);
                }
              : null,
          onLocateCluster: _selectedCluster?.centroidLat != null &&
                  _selectedCluster?.centroidLng != null
              ? () {
                  _mapController.move(
                    LatLng(
                      _selectedCluster!.centroidLat!,
                      _selectedCluster!.centroidLng!,
                    ),
                    14,
                  );
                  setState(() => _selectedCluster = null);
                }
              : null,
        ),
      ),
    );
  }

  Future<LatLng?> _fetchUserLocation() async {
    final service = ref.read(_mapGpsServiceProvider);
    final result = await service.getCurrentFix();
    final fix = result.fix;
    if (fix == null) return null;
    final loc = LatLng(fix.latitude, fix.longitude);
    setState(() => _userLocation = loc);
    return loc;
  }
}
