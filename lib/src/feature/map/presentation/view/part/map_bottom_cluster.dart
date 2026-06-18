part of '../map_screen.dart';

class _ClusterContent extends StatelessWidget {
  const _ClusterContent({
    required this.cluster,
    required this.onClose,
    this.onLocateOnMap,
  });

  final MapClusterFeature cluster;
  final VoidCallback onClose;
  final VoidCallback? onLocateOnMap;

  @override
  Widget build(BuildContext context) {
    final riskColor = switch ((cluster.riskTier ?? '').toLowerCase()) {
      'critical' => context.color.critical,
      'high' => context.color.high,
      'moderate' => context.color.moderate,
      'low' => context.color.low,
      _ => context.color.info,
    };

    return AnimatedCard(child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: riskColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(color: riskColor.withValues(alpha: 0.3)),
              ),
              child: Center(
                child: Text(
                  cluster.reportCount.toString(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: riskColor,
                    fontFamily: 'JetBrains Mono',
                  ),
                ),
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          cluster.name ?? 'Cluster',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: context.color.text.primary,
                            height: 1.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (cluster.riskTier != null)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: riskColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(4.r),
                            border: Border.all(color: riskColor.withValues(alpha: 0.3)),
                          ),
                          child: Text(
                            cluster.riskTier!,
                            style: TextStyle(
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w600,
                              color: riskColor,
                              height: 1.2,
                            ),
                          ),
                        ),
                      4.horizontalSpace,
                      GestureDetector(
                        onTap: onClose,
                        child: Container(
                          padding: EdgeInsets.all(4.r),
                          decoration: BoxDecoration(
                            color: context.color.bgPanelSoft,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Icon(Icons.close, size: 14.r, color: context.color.text.tertiary),
                        ),
                      ),
                    ],
                  ),
                  3.verticalSpace,
                  Text(
                    '${cluster.reportCount} reports · mean CBRS ${(cluster.meanCbrs ?? 0).toStringAsFixed(1)}',
                    style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (onLocateOnMap != null) ...[
          8.verticalSpace,
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  icon: Icons.my_location,
                  label: 'Locate on map',
                  onPressed: onLocateOnMap!,
                ),
              ),
            ],
          ),
        ],
      ],
    ));
  }
}
