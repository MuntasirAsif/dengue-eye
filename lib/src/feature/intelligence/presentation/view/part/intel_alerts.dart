part of '../intelligence_screen.dart';

class _AlertCard extends StatelessWidget {
  const _AlertCard({required this.item});
  final AlertItem item;

  @override
  Widget build(BuildContext context) {
    return AnimatedCard(
      child: DengueCard(
      borderColor: switch ((item.severity ?? '').toLowerCase()) {
        'critical' => context.color.statusRed.withValues(alpha: 0.5),
        'high' => context.color.statusAmber.withValues(alpha: 0.5),
        _ => context.color.border,
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: switch ((item.severity ?? '').toLowerCase()) {
              'critical' => context.color.statusRed,
              'high' => context.color.statusAmber,
              _ => context.color.statusBlue,
            },
            size: 18.r,
          ),
          10.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title ?? item.alertType ?? 'Operational alert',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: context.color.text.primary,
                          height: 1.25,
                        ),
                      ),
                    ),
                    DengueBadge(
                      label: item.severity ?? 'info',
                      type: switch ((item.severity ?? '').toLowerCase()) {
                        'critical' => BadgeType.critical,
                        'high' => BadgeType.high,
                        'watch' => BadgeType.watch,
                        'low' => BadgeType.low,
                        _ => BadgeType.info,
                      },
                    ),
                  ],
                ),
                if (item.message != null) ...[
                  4.verticalSpace,
                  Text(
                    item.message!,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.color.text.secondary,
                      height: 1.45,
                    ),
                  ),
                ],
                if (item.ward != null) ...[
                  4.verticalSpace,
                  Text(
                    item.ward!,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: context.color.text.tertiary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
