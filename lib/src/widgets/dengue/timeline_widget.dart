import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';

enum TimelineState { done, active, pending }

class TimelineItem extends StatelessWidget {
  const TimelineItem({
    super.key,
    required this.title,
    required this.state,
    this.subtitle,
    this.isLast = false,
  });

  final String title;
  final String? subtitle;
  final TimelineState state;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 18.r,
            child: Column(
              children: [
                _dot(context),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      color: context.color.borderSoft,
                      margin: EdgeInsets.only(top: 3.h),
                    ),
                  ),
              ],
            ),
          ),
          9.horizontalSpace,
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 14.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: _contentColor(context),
                      fontWeight: state == TimelineState.active
                          ? FontWeight.w600
                          : FontWeight.w400,
                      height: 1.35,
                    ),
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: EdgeInsets.only(top: 3.h),
                      child: Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: context.color.text.tertiary,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(BuildContext context) {
    return Container(
      width: 13.r,
      height: 13.r,
      margin: EdgeInsets.only(top: 2.h),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: switch (state) {
          TimelineState.done => context.color.primary,
          TimelineState.active => context.color.statusAmber,
          TimelineState.pending => const Color(0x14FFFFFF),
        },
        border: state == TimelineState.pending
            ? Border.all(color: context.color.borderStrong)
            : null,
        boxShadow: state == TimelineState.active
            ? [
                BoxShadow(
                  color: context.color.statusAmber.withValues(alpha: 0.17),
                  blurRadius: 0,
                  spreadRadius: 4,
                ),
              ]
            : null,
      ),
    );
  }

  Color _contentColor(BuildContext context) {
    return switch (state) {
      TimelineState.done => context.color.statusGreen,
      TimelineState.active => context.color.statusAmber,
      TimelineState.pending => context.color.text.secondary,
    };
  }
}
