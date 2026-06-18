part of '../map_screen.dart';

class _MapBody extends ConsumerWidget {
  const _MapBody({
    required this.mapController,
    required this.riskFilter,
    required this.daysBack,
    required this.showReports,
    required this.showClusters,
    required this.showForecast,
    required this.showWards,
    required this.selectedReport,
    required this.selectedCluster,
    required this.selectedWard,
    required this.userLocation,
    required this.currentBbox,
    required this.onRiskFilter,
    required this.onDaysBack,
    required this.onClearSelections,
    required this.onSelectReport,
    required this.onSelectCluster,
    required this.onSelectWard,
    required this.onToggleLayer,
    required this.onRecenter,
    required this.onCloseBottomCard,
    required this.onOpenDetail,
    required this.onLocateReport,
    required this.onLocateCluster,
  });

  final MapController mapController;
  final String? riskFilter;
  final int daysBack;
  final bool showReports, showClusters, showForecast, showWards;
  final MapReportItem? selectedReport;
  final MapClusterFeature? selectedCluster;
  final WardFeature? selectedWard;
  final LatLng? userLocation;
  final _Bbox? currentBbox;

  final ValueChanged<String?> onRiskFilter;
  final ValueChanged<int> onDaysBack;
  final VoidCallback onClearSelections;
  final ValueChanged<MapReportItem> onSelectReport;
  final ValueChanged<MapClusterFeature> onSelectCluster;
  final ValueChanged<WardFeature> onSelectWard;
  final ValueChanged<String> onToggleLayer;
  final VoidCallback onRecenter;
  final VoidCallback onCloseBottomCard;
  final VoidCallback? onOpenDetail;
  final VoidCallback? onLocateReport;
  final VoidCallback? onLocateCluster;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportsAsync = ref.watch(
      _mapReportsProvider(
        _MapFilters(
          riskTier: riskFilter,
          daysBack: daysBack,
          bbox: currentBbox,
        ),
      ),
    );
    final clustersAsync = ref.watch(_mapClustersProvider);
    final forecastAsync = ref.watch(_forecastSummaryProvider);
    final wardsAsync = ref.watch(_forecastWardsProvider);
    final wardLookupAsync = ref.watch(wardLookupProvider);

    return Column(
      children: [
        AnimatedSectionX(
          child: _MapHeader(
            riskFilter: riskFilter,
            daysBack: daysBack,
            reportsCount: reportsAsync.maybeWhen(
              data: (data) => data?.total ?? 0,
              orElse: () => 0,
            ),
            onRiskFilter: onRiskFilter,
            onDaysBack: onDaysBack,
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              FlutterMap(
                mapController: mapController,
                options: MapOptions(
                  initialCenter: const LatLng(23.7809, 90.3792),
                  initialZoom: 13,
                  onTap: (_, latlng) {
                    if (showWards) {
                      final lookup = wardLookupAsync.maybeWhen(
                        data: (l) => l,
                        orElse: () => null,
                      );
                      final ward = lookup?.findAt(latlng);
                      if (ward != null) {
                        onSelectWard(ward);
                        return;
                      }
                    }
                    onClearSelections();
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
                    subdomains: const ['a', 'b', 'c', 'd'],
                    userAgentPackageName: 'com.dengueeye.app',
                    retinaMode: RetinaMode.isHighDensity(context),
                  ),
                  if (showWards)
                    _WardLayerWidget(
                      wardLookupAsync: wardLookupAsync,
                      selectedWard: selectedWard,
                    ),
                  if (showForecast)
                    _ForecastLayerWidget(
                      wardsAsync: wardsAsync,
                      wardLookupAsync: wardLookupAsync,
                    ),
                  if (showClusters)
                    _ClusterLayerWidget(
                      clustersAsync: clustersAsync,
                      onTapCluster: (c) => onSelectCluster(c),
                    ),
                  if (showReports)
                    _ReportLayerWidget(
                      reportsAsync: reportsAsync,
                      onTapReport: (r) => onSelectReport(r),
                    ),
                  _UserLocationLayerWidget(userLocation: userLocation),
                  _buildLegendLayer(),
                ],
              ),
              Positioned(
                right: 10.w,
                top: 10.h,
                child: AnimatedSection(
                  child: _MapLayerToggle(
                    showReports: showReports,
                    showClusters: showClusters,
                    showForecast: showForecast,
                    showWards: showWards,
                    onToggle: onToggleLayer,
                  ),
                ),
              ),
              Positioned(
                right: 10.w,
                bottom: 130.h,
                child: AnimatedSection(
                  child: _RecenterButton(onPressed: onRecenter),
                ),
              ),
              Positioned(
                left: 10.w,
                right: 10.w,
                bottom: 10.h,
                child: _buildBottomCard(
                  reportsAsync: reportsAsync,
                  clustersAsync: clustersAsync,
                  forecastAsync: forecastAsync,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLegendLayer() => RichAttributionWidget(
    attributions: [TextSourceAttribution('© OpenStreetMap · CartoDB')],
  );

  Widget _buildBottomCard({
    required AsyncValue<MapReportsPage?> reportsAsync,
    required AsyncValue<List<MapClusterFeature>> clustersAsync,
    required AsyncValue<ForecastSummary?> forecastAsync,
  }) {
    final summary = forecastAsync.maybeWhen(data: (s) => s, orElse: () => null);
    final cardKey = ValueKey(
      '${selectedReport?.id ?? selectedCluster?.clusterId ?? selectedWard?.wardNo ?? 'summary'}_'
      '${selectedReport?.hashCode ?? selectedCluster?.hashCode ?? selectedWard?.hashCode ?? 0}',
    );
    Widget content;
    if (selectedWard != null) {
      final wardNum = selectedWard!.wardNo.replaceAll(RegExp(r'[^0-9]'), '');
      var total = 0, red = 0, yellow = 0, green = 0;
      final page = reportsAsync.maybeWhen(data: (d) => d, orElse: () => null);
      for (final r in page?.items ?? []) {
        final rWard = (r.ward ?? '').replaceAll(RegExp(r'[^0-9]'), '');
        if (rWard != wardNum) continue;
        total++;
        switch ((r.riskTier ?? '').toLowerCase()) {
          case 'critical':
          case 'high':
            red++;
          case 'moderate':
          case 'watch':
            yellow++;
          case 'low':
            green++;
        }
      }
      content = _WardContent(
        ward: selectedWard!,
        reportTotal: total,
        reportRed: red,
        reportYellow: yellow,
        reportGreen: green,
        onClose: onCloseBottomCard,
      );
    } else if (selectedReport != null) {
      content = _ReportContent(
        report: selectedReport!,
        onClose: onCloseBottomCard,
        onOpenDetail: onOpenDetail ?? () {},
        onLocateOnMap: onLocateReport,
      );
    } else if (selectedCluster != null) {
      content = _ClusterContent(
        cluster: selectedCluster!,
        onClose: onCloseBottomCard,
        onLocateOnMap: onLocateCluster,
      );
    } else {
      content = _SummaryContent(
        reportsCount: reportsAsync.maybeWhen(
          data: (d) => d?.total ?? 0,
          orElse: () => 0,
        ),
        clustersCount: clustersAsync.maybeWhen(
          data: (c) => c.length,
          orElse: () => 0,
        ),
        summary: summary,
      );
    }
    return AnimatedSection(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.3),
            end: Offset.zero,
          ).animate(animation),
          child: FadeTransition(opacity: animation, child: child),
        ),
        child: _MapBottomCard(
          key: cardKey,
          onClose: onCloseBottomCard,
          child: content,
        ),
      ),
    );
  }
}

class _WardContent extends StatelessWidget {
  const _WardContent({
    required this.ward,
    required this.reportTotal,
    required this.reportRed,
    required this.reportYellow,
    required this.reportGreen,
    required this.onClose,
  });

  final WardFeature ward;
  final int reportTotal;
  final int reportRed;
  final int reportYellow;
  final int reportGreen;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final n = ward.wardNo.replaceAll(RegExp(r'[^0-9]'), '');
    final label = n.isNotEmpty ? 'Ward $n' : ward.wardNo;

    return AnimatedSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.place, size: 16.r, color: context.color.primary),
              6.horizontalSpace,
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: context.color.text.primary,
                    height: 1.25,
                  ),
                ),
              ),
              if (ward.cityName.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: context.color.accentSoft,
                    borderRadius: BorderRadius.circular(5.r),
                    border: Border.all(color: context.color.accentBorder),
                  ),
                  child: Text(
                    ward.cityName,
                    style: TextStyle(fontSize: 9.sp, color: context.color.primary),
                  ),
                ),
            ],
          ),
          6.verticalSpace,
          Row(
            children: [
              _statBox(context, 'Reports', reportTotal.toString(), null),
              6.horizontalSpace,
              _statBox(context, 'Red', reportRed.toString(), context.color.critical),
              6.horizontalSpace,
              _statBox(context, 'Yellow', reportYellow.toString(), context.color.moderate),
              6.horizontalSpace,
              _statBox(context, 'Green', reportGreen.toString(), context.color.low),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(BuildContext context, String label, String value, Color? dotColor) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: context.color.bgPanelSoft,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (dotColor != null)
              Padding(
                padding: EdgeInsets.only(bottom: 2.h),
                child: Container(
                  width: 7.r,
                  height: 7.r,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: dotColor),
                ),
              ),
            Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: dotColor ?? context.color.text.primary,
              ),
            ),
            2.verticalSpace,
              Text(
              label,
              style: TextStyle(
                fontSize: 9.sp,
                color: context.color.text.tertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
