part of '../report_screen.dart';

class _AppBarHeader extends StatelessWidget {
  const _AppBarHeader({
    required this.wsState,
    required this.canReset,
    required this.onReset,
  });
  final WsConnectionState wsState;
  final bool canReset;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final live = wsState == WsConnectionState.connected;
    return AnimatedSectionX(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: context.color.scaffoldBackground.withValues(alpha: 0.96),
          border: Border(bottom: BorderSide(color: context.color.borderSoft)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Report a dengue site',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: context.color.text.primary,
                    ),
                  ),
                  2.verticalSpace,
                  Text(
                    'Three quick steps. About 30 seconds.',
                    style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary),
                  ),
                ],
              ),
            ),
            DengueBadge(
              label: live ? 'live updates' : 'sending…',
              icon: live ? Icons.bolt : Icons.cloud_sync,
              type: live ? BadgeType.low : BadgeType.watch,
            ),
            if (canReset) ...[
              8.horizontalSpace,
              GestureDetector(
                onTap: onReset,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: context.color.bgPanelSoft,
                    borderRadius: BorderRadius.circular(999.r),
                    border: Border.all(color: context.color.borderSoft),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.refresh, size: 12.r, color: context.color.text.secondary),
                      4.horizontalSpace,
                      Text(
                        'Reset',
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: context.color.text.secondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Container(
        margin: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 4.h),
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: context.color.accentSoft,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: context.color.accentBorder),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.health_and_safety_outlined, color: context.color.primary, size: 22.r),
            10.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Help track dengue in your ward',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,
                      color: context.color.text.primary,
                      height: 1.3,
                    ),
                  ),
                  4.verticalSpace,
                  Text(
                    'A clear photo of standing water, plus your location, helps operations send cleanup teams to the right place.',
                    style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.4),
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
