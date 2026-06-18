import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';

enum BadgeType { accent, critical, high, watch, low, info }

class DengueBadge extends StatelessWidget {
  const DengueBadge({
    super.key,
    required this.label,
    this.icon,
    this.type = BadgeType.accent,
  });

  final String label;
  final IconData? icon;
  final BadgeType type;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color border, Color fg) = _colors(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 10.r, color: fg),
            3.horizontalSpace,
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: fg,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  (Color, Color, Color) _colors(BuildContext context) {
    final c = context.color;
    return switch (type) {
      BadgeType.accent => (c.accentSoft, c.accentBorder, c.primary),
      BadgeType.critical => (c.statusRedSoft, c.statusRed.withValues(alpha: 0.32), c.statusRed),
      BadgeType.high => (c.statusAmberSoft, c.high.withValues(alpha: 0.32), c.high),
      BadgeType.watch => (c.statusAmberSoft, c.statusAmber.withValues(alpha: 0.32), c.statusAmber),
      BadgeType.low => (c.statusGreenSoft, c.statusGreen.withValues(alpha: 0.32), c.statusGreen),
      BadgeType.info => (c.statusBlueSoft, c.statusBlue.withValues(alpha: 0.32), c.statusBlue),
    };
  }
}
