part of '../me_screen.dart';

class _KeyStatsRow extends StatelessWidget {
  const _KeyStatsRow({required this.stats});
  final ContributionStats? stats;

  @override
  Widget build(BuildContext context) {
    final s = stats;
    Widget box(String value, String label, {Color? valueColor}) {
      return Expanded(
        child: StatBox(value: value, label: label, valueColor: valueColor),
      );
    }

    return DengueCard(
      child: Row(
        children: [
          box((s?.totalReports ?? 0).toString(), 'reports'),
          box(
            (s?.completedReports ?? 0).toString(),
            'completed',
            valueColor: context.color.primary,
          ),
          box(
            (s?.campaignCount ?? 0).toString(),
            'campaigns',
            valueColor: context.color.statusAmber,
          ),
          box(
            (s?.contributionScore ?? 0).toString(),
            'score',
            valueColor: context.color.primary,
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
    this.count = 0,
  });

  final IconData icon;
  final String label;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DengueCard(
        child: Row(
          children: [
            Container(
              width: 36.r,
              height: 36.r,
              decoration: BoxDecoration(
                color: context.color.accentSoft,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: context.color.accentBorder),
              ),
              child: Icon(icon, size: 18.r, color: context.color.primary),
            ),
            10.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: context.color.text.primary,
                    ),
                  ),
                  2.verticalSpace,
                  Text(
                    count > 0 ? '$count total' : 'Open',
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: context.color.text.secondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 16.r,
              color: context.color.text.tertiary,
            ),
          ],
        ),
      ),
    );
  }
}
