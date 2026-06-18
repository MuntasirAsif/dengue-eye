part of '../map_screen.dart';

class _ReportContent extends StatelessWidget {
  const _ReportContent({
    required this.report,
    required this.onClose,
    this.onOpenDetail,
    this.onLocateOnMap,
  });

  final MapReportItem report;
  final VoidCallback onClose;
  final VoidCallback? onOpenDetail;
  final VoidCallback? onLocateOnMap;

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        MediaUrlResolver.resolve(report.thumbnailUrl) ??
        MediaUrlResolver.resolve(report.imageUrl);
    final ciPct = report.visionScore != null
        ? 'CI ${(report.visionScore! * 100).round()}%'
        : null;
    final riskColor = switch ((report.riskTier ?? '').toLowerCase()) {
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
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: SizedBox(
                width: 64.r,
                height: 64.r,
                child: imageUrl != null
                    ? CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => Container(
                          color: context.color.bgPanelSoft,
                          child: Icon(Icons.broken_image, color: context.color.text.tertiary),
                        ),
                      )
                    : Container(
                        color: context.color.bgPanelSoft,
                        child: Icon(Icons.image_not_supported, color: context.color.text.tertiary),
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
                          report.ward ?? 'Report',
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
                      if (report.riskTier != null)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: riskColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(4.r),
                            border: Border.all(color: riskColor.withValues(alpha: 0.3)),
                          ),
                          child: Text(
                            report.riskTier!,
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
                  4.verticalSpace,
                  if (ciPct != null)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                      decoration: BoxDecoration(
                        color: _ciColor(report.visionScore).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                      child: Text(
                        ciPct,
                        style: TextStyle(
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w600,
                          color: _ciColor(report.visionScore),
                          fontFamily: 'JetBrains Mono',
                        ),
                      ),
                    ),
                  if (report.annotation != null) ...[
                    3.verticalSpace,
                    Text(
                      report.annotation!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10.sp, color: context.color.text.tertiary),
                    ),
                  ],
                  if (report.createdAt != null)
                    Text(
                      _timeAgo(report.createdAt),
                      style: TextStyle(fontSize: 9.sp, color: context.color.text.tertiary),
                    ),
                ],
              ),
            ),
          ],
        ),
        8.verticalSpace,
        Row(
          children: [
            if (onLocateOnMap != null)
              Expanded(
                child: _ActionButton(
                  icon: Icons.my_location,
                  label: 'Open on map',
                  onPressed: onLocateOnMap!,
                ),
              ),
            if (onLocateOnMap != null && onOpenDetail != null) 6.horizontalSpace,
            if (onOpenDetail != null)
              Expanded(
                child: _ActionButton(
                  icon: Icons.arrow_forward,
                  label: 'View detail',
                  onPressed: onOpenDetail!,
                ),
              ),
          ],
        ),
      ],
    ));
  }
}
