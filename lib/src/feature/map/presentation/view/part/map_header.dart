part of '../map_screen.dart';

class _MapHeader extends StatelessWidget {
  const _MapHeader({
    required this.riskFilter,
    required this.daysBack,
    required this.reportsCount,
    required this.onRiskFilter,
    required this.onDaysBack,
  });

  final String? riskFilter;
  final int daysBack;
  final int reportsCount;
  final ValueChanged<String?> onRiskFilter;
  final ValueChanged<int> onDaysBack;

  @override
  Widget build(BuildContext context) {
    return AnimatedSectionX(
      child: Container(
        height: 47.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: context.color.scaffoldBackground.withValues(alpha: 0.98),
          border: Border(bottom: BorderSide(color: context.color.borderSoft)),
        ),
        child: Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ..._riskChips(),
                    6.horizontalSpace,
                    ..._daysChips(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: VerticalDivider(color: context.color.borderSoft),
            ),
            2.horizontalSpace,
            Text(
              '$reportsCount reports',
              style: TextStyle(
                fontSize: 10.sp,
                color: context.color.text.tertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _riskChips() {
    const tiers = ['critical', 'high', 'moderate', 'low', 'info'];
    return tiers
        .map(
          (tier) => Padding(
            padding: EdgeInsets.only(right: 6.w),
            child: GestureDetector(
              onTap: () => onRiskFilter(riskFilter == tier ? null : tier),
              child: DengueBadge(
                label: tier,
                type: _riskType(tier, riskFilter == tier),
              ),
            ),
          ),
        )
        .toList();
  }

  List<Widget> _daysChips() {
    const days = [1, 7, 30];
    return days
        .map(
          (d) => Padding(
            padding: EdgeInsets.only(right: 6.w),
            child: GestureDetector(
              onTap: () => onDaysBack(d),
              child: DengueBadge(
                label: '${d}d',
                type: daysBack == d ? BadgeType.watch : BadgeType.info,
              ),
            ),
          ),
        )
        .toList();
  }

  static BadgeType _riskType(String tier, bool active) {
    if (!active) return BadgeType.info;
    switch (tier) {
      case 'critical':
        return BadgeType.critical;
      case 'high':
        return BadgeType.high;
      case 'moderate':
        return BadgeType.watch;
      case 'low':
        return BadgeType.low;
      default:
        return BadgeType.info;
    }
  }
}
