import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';

class StatBox extends StatelessWidget {
  const StatBox({
    super.key,
    required this.value,
    required this.label,
    this.valueColor,
  });

  final String value;
  final String label;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 6.w),
      decoration: BoxDecoration(
        color: context.color.bgPanelSoft,
        borderRadius: BorderRadius.circular(9.r),
        border: Border.all(color: context.color.borderSoft),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontFamily: 'JetBrains Mono',
              fontSize: 17.sp,
              fontWeight: FontWeight.w600,
              color: valueColor ?? context.color.text.primary,
              height: 1,
            ),
          ),
          3.verticalSpace,
          Text(
            label,
            style: TextStyle(
              color: context.color.text.tertiary,
              fontSize: 9.sp,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
