import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';

class AudioPlayerWidget extends StatelessWidget {
  const AudioPlayerWidget({
    super.key,
    this.title,
    this.duration = '0:00 / 1:24',
    this.progress = 0.38,
    this.lang = 'EN',
  });

  final String? title;
  final String duration;
  final double progress;
  final String lang;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(9.r),
      decoration: BoxDecoration(
        color: context.color.bgPanelSoft,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: context.color.borderSoft),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 34.r,
              height: 34.r,
              decoration: const BoxDecoration(
                color: Color(0xFF34B27B),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.play_arrow, color: const Color(0xFF05090D), size: 18.r),
            ),
          ),
          9.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: context.color.text.primary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                SizedBox(
                  height: title != null ? 6.h : 0,
                ),
                Container(
                  height: 3.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(99.r),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF34B27B),
                        borderRadius: BorderRadius.circular(99.r),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Text(
                    duration,
                    style: TextStyle(
                      fontFamily: 'JetBrains Mono',
                      fontSize: 10.sp,
                      color: context.color.text.tertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          8.horizontalSpace,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
            decoration: BoxDecoration(
              color: context.color.accentSoft,
              borderRadius: BorderRadius.circular(5.r),
              border: Border.all(color: context.color.accentBorder),
            ),
            child: Text(
              lang,
              style: TextStyle(
                fontSize: 9.sp,
                color: context.color.primary,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
