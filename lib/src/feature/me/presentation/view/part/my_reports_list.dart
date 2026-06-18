part of '../my_reports_screen.dart';

class _ReportRow extends StatelessWidget {
  const _ReportRow({required this.item});
  final MyReportItem item;
  @override
  Widget build(BuildContext context) {
    final url = MediaUrlResolver.resolve(item.thumbnailUrl ?? item.imageUrl);
    return GestureDetector(
      onTap: () {
        if (item.id != null) {
          context.push('${RouteConst.reportDetail}?id=${item.id}');
        }
      },
      child: DengueCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6.r),
              child: SizedBox(
                width: 60.w,
                height: 60.h,
                child: url != null
                    ? CachedNetworkImage(
                        imageUrl: url,
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => Container(
                          color: context.color.bgPanelSoft,
                          alignment: Alignment.center,
                          child: Icon(Icons.image,
                              color: context.color.text.tertiary),
                        ),
                      )
                    : Container(
                        color: context.color.bgPanelSoft,
                        alignment: Alignment.center,
                        child: Icon(Icons.image,
                            color: context.color.text.tertiary),
                      ),
              ),
            ),
            10.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.displayLocation ??
                        item.wardName ??
                        item.ward ??
                        'Report',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: context.color.text.primary,
                    ),
                  ),
                  if (item.siteType != null)
                    Text(
                      item.siteType!,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.color.text.secondary,
                      ),
                    ),
                  4.verticalSpace,
                  Row(
                    children: [
                      DengueBadge(
                        label: item.riskTier ?? 'pending',
                        type: switch ((item.riskTier ?? '').toLowerCase()) {
                          'critical' => BadgeType.critical,
                          'high' => BadgeType.high,
                          'moderate' => BadgeType.watch,
                          'low' => BadgeType.low,
                          _ => BadgeType.info,
                        },
                      ),
                      6.horizontalSpace,
                      if (item.visionScore != null)
                        Text(
                          'CI ${(item.visionScore! * 100).round()}',
                          style: TextStyle(
                            fontSize: 9.sp,
                            fontFamily: 'JetBrains Mono',
                            color: context.color.text.tertiary,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShimmerList extends StatelessWidget {
  const _ShimmerList();
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        itemCount: 8,
        itemBuilder: (_, _) => Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: DengueCard(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.circle)),
              title: Text('Report title'),
              subtitle: Text('Ward 00 . 2 hours ago'),
              trailing: Text('High'),
            ),
          ),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.note_alt_outlined,
              color: context.color.text.tertiary, size: 36.r),
          10.verticalSpace,
          Text(
            'No reports match these filters.',
            style: TextStyle(
              fontSize: 12.sp,
              color: context.color.text.secondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message,
              style: TextStyle(color: context.color.statusRed, fontSize: 12.sp)),
          10.verticalSpace,
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

class _LoadMoreSentinel extends StatelessWidget {
  const _LoadMoreSentinel();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Center(
        child: SizedBox(
          width: 18.r,
          height: 18.r,
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}
