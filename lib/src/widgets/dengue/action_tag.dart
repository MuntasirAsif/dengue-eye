import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';

class ActionTag extends StatelessWidget {
  const ActionTag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: context.color.accentSoft,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: context.color.accentBorder.withValues(alpha: 0.2)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9.sp,
          color: context.color.primary,
          height: 1,
        ),
      ),
    );
  }
}

class TagRow extends StatelessWidget {
  const TagRow(this.labels, {super.key});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 5.w,
      runSpacing: 4.h,
      children: labels.map((l) => ActionTag(l)).toList(),
    );
  }
}
