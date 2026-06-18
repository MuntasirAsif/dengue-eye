part of '../activity_screen.dart';

Widget _header(BuildContext context, int count, VoidCallback onRefresh) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
    decoration: BoxDecoration(
      color: context.color.scaffoldBackground.withValues(alpha: 0.96),
      border: Border(bottom: BorderSide(color: context.color.borderSoft)),
    ),
    child: Row(
      children: [
        IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back, color: context.color.text.primary),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recent activity',
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: context.color.text.primary,
                ),
              ),
              Text(
                '$count event${count == 1 ? '' : 's'}',
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.color.text.secondary,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onRefresh,
          icon: Icon(Icons.refresh, color: context.color.text.primary),
        ),
      ],
    ),
  );
}

class _ActivityItemRow extends StatelessWidget {
  const _ActivityItemRow({required this.item});
  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final (icon, iconColor, title) = switch (item.type) {
      'completed_analysis' || 'analysis_completed' => (
        Icons.check,
        context.color.primary,
        'Analysis completed',
      ),
      'report_submitted' || 'submission' => (
        Icons.upload_file,
        context.color.statusBlue,
        'Report submitted',
      ),
      'joined_campaign' || 'campaign_joined' => (
        Icons.group,
        context.color.statusAmber,
        'Joined campaign',
      ),
      _ => (
        Icons.bolt,
        context.color.text.secondary,
        item.message ?? item.type,
      ),
    };
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: dengue_widgets.ActivityItem(
        icon: icon,
        title: title,
        subtitle: [
          if (item.ward != null) item.ward!,
          if (item.riskTier != null) item.riskTier!,
          if (item.processedAt != null) _shortTime(item.processedAt!),
        ].whereType<String>().join(' · '),
        badge: item.riskTier ?? item.status,
        badgeType: switch ((item.riskTier ?? '').toLowerCase()) {
          'critical' => BadgeType.critical,
          'high' => BadgeType.high,
          'moderate' => BadgeType.watch,
          'low' => BadgeType.low,
          _ => BadgeType.info,
        },
        iconColor: iconColor,
      ),
    );
  }

  String _shortTime(String iso) {
    try {
      final dt = DateTime.parse(iso).toLocal();
      return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return iso;
    }
  }
}

class _ShimmerActivity extends StatelessWidget {
  const _ShimmerActivity();
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Column(
          children: List.generate(10, (_) => Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.circle)),
              title: Text('Activity item title'),
              subtitle: Text('2 hours ago'),
            ),
          )),
        ),
      ),
    );
  }
}

class _EmptyActivity extends StatelessWidget {
  const _EmptyActivity();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.history,
              color: context.color.text.tertiary, size: 36.r),
          10.verticalSpace,
          Text(
            'No activity yet.',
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
          TextButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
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
