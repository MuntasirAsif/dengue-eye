import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';

class MetricBox extends StatelessWidget {
  const MetricBox({
    super.key,
    required this.value,
    required this.label,
    this.valueColor,
    this.helper,
  });

  final String value;
  final String label;
  final Color? valueColor;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: context.color.bgPanelSoft,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: context.color.borderSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? context.color.text.primary,
              fontFamily: 'JetBrains Mono',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              height: 1,
            ),
          ),
          4.verticalSpace,
          Text(
            label,
            style: TextStyle(
              color: context.color.text.tertiary,
              fontSize: 9.sp,
              height: 1.2,
            ),
          ),
          if (helper != null) ...[
            4.verticalSpace,
            Text(
              helper!,
              style: TextStyle(
                color: context.color.text.tertiary,
                fontSize: 9.sp,
                height: 1.3,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
