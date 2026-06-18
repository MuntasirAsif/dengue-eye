import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';

class DengueCard extends StatelessWidget {
  const DengueCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding ?? EdgeInsets.all(11.r),
      decoration: BoxDecoration(
        color: context.color.bgShell,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: borderColor ?? context.color.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 24.r,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class DengueSoftCard extends StatelessWidget {
  const DengueSoftCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
  });

  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding ?? EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: context.color.bgPanelSoft,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: context.color.borderSoft),
      ),
      child: child,
    );
  }
}
