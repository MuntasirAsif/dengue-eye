import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';
import 'dengue_badge.dart';

class CapturePreview extends StatelessWidget {
  const CapturePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 255.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.color.primary.withValues(alpha: 0.08),
            Colors.transparent,
          ],
        ),
        border: Border(bottom: BorderSide(color: context.color.borderSoft)),
        color: const Color(0xFF05090D),
      ),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 0.78.sw,
              height: 0.62.sw,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: context.color.primary.withValues(alpha: 0.45),
                  style: BorderStyle.solid,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    context.color.primary.withValues(alpha: 0.12),
                    Colors.white.withValues(alpha: 0.02),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 0.1.sw,
                    right: 0.1.sw,
                    top: 0.36.sw,
                    child: Container(
                      height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            context.color.primary.withValues(alpha: 0.75),
                            Colors.transparent,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: context.color.primary.withValues(alpha: 0.4),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      width: 0.72.sw,
                      height: 0.42.sw,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: context.color.primary.withValues(alpha: 0.28),
                        ),
                        gradient: LinearGradient(
                           colors: [
                            context.color.primary.withValues(alpha: 0.16),
                            Colors.transparent,
                            context.color.primary.withValues(alpha: 0.16),
                          ],
                          stops: const [0, 0.5, 1],
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'drain detected',
                          style: TextStyle(
                            fontFamily: 'JetBrains Mono',
                            fontSize: 10.sp,
                            color: Colors.white.withValues(alpha: 0.52),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 12.w,
            bottom: 12.h,
            child: Row(
              children: [
                DengueBadge(
                  label: 'GPS locked',
                  icon: Icons.my_location,
                  type: BadgeType.accent,
                ),
                6.horizontalSpace,
                DengueBadge(label: 'Ward 16', type: BadgeType.watch),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
