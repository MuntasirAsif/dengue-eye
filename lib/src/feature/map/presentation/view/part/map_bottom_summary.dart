part of '../map_screen.dart';

class _SummaryContent extends StatelessWidget {
  const _SummaryContent({
    required this.reportsCount,
    required this.clustersCount,
    required this.summary,
  });

  final int reportsCount;
  final int clustersCount;
  final ForecastSummary? summary;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.map_outlined, size: 16.r, color: context.color.primary),
              6.horizontalSpace,
              Expanded(
                child: Text(
                  summary?.topHotspots.isNotEmpty == true
                      ? 'Top hotspot · ${summary!.topHotspots.first['ward'] ?? 'Wards'}'
                      : 'Live dengue eye map',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.text.primary,
                    height: 1.25,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: context.color.accentSoft,
                  borderRadius: BorderRadius.circular(5.r),
                  border: Border.all(color: context.color.accentBorder),
                ),
                child: Text(
                  summary?.forecastDate != null ? 'forecast' : 'live',
                  style: TextStyle(fontSize: 9.sp, color: context.color.primary),
                ),
              ),
            ],
          ),
          4.verticalSpace,
          Text(
            summary != null
                ? '${summary!.highRiskWards} high-risk · ${summary!.criticalWards} critical · $reportsCount reports'
                : '$reportsCount reports · $clustersCount clusters',
            style: TextStyle(
              fontSize: 11.sp,
              color: context.color.text.secondary,
              height: 1.45,
            ),
          ),
          6.verticalSpace,
          StaggeredColumn(
            stagger: 30,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _legendDot(context, 'critical', context.color.critical),
              _legendDot(context, 'high', context.color.high),
              _legendDot(context, 'watch', context.color.moderate),
              _legendDot(context, 'low', context.color.low),
              _legendDot(context, 'you', const Color(0xFF0EA5E9)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendDot(BuildContext context, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7.r,
          height: 7.r,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        4.horizontalSpace,
        Text(
          label,
          style: TextStyle(fontSize: 9.sp, color: context.color.text.secondary),
        ),
      ],
    );
  }
}
