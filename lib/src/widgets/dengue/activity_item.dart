import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';
import 'dengue_badge.dart';

class ActivityItem extends StatelessWidget {
  const ActivityItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.badge,
    this.badgeType = BadgeType.info,
    this.iconColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? badge;
  final BadgeType badgeType;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: context.color.bgPanelSoft,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: context.color.borderSoft),
            ),
            child: Icon(
              icon,
              size: 18.r,
              color: iconColor ?? context.color.primary,
            ),
          ),
          9.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.text.primary,
                    height: 1.25,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.color.text.secondary,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          if (badge != null)
            DengueBadge(label: badge!, type: badgeType)
          else
            const SizedBox.shrink(),
        ],
      ),
    );
  }
}
