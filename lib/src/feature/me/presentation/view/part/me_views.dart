part of '../me_screen.dart';

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return DengueCard(
      borderColor: context.color.statusRed.withValues(alpha: 0.4),
      child: Text(
        message,
        style: TextStyle(fontSize: 11.sp, color: context.color.statusRed),
      ),
    );
  }
}

class _EmptyActivity extends StatelessWidget {
  const _EmptyActivity();
  @override
  Widget build(BuildContext context) {
    return DengueCard(
      child: Row(
        children: [
          Icon(Icons.timeline, color: context.color.text.tertiary, size: 16.r),
          8.horizontalSpace,
          Expanded(
            child: Text(
              'No activity yet.',
              style:
                  TextStyle(fontSize: 11.sp, color: context.color.text.secondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityItemView extends StatelessWidget {
  const _ActivityItemView({required this.item});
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
    return dengue_widgets.ActivityItem(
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
    );
  }
}

class _SignOutBtn extends StatelessWidget {
  const _SignOutBtn({required this.onPressed});
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        side: BorderSide(color: context.color.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.logout, size: 16.r, color: context.color.statusRed),
          7.horizontalSpace,
          Text(
            'Sign out',
            style: TextStyle(
              fontSize: 13.sp,
              color: context.color.statusRed,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
