import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/static/theme/theme.dart';
import '../view/feed_screen.dart';

class UpdateCard extends StatelessWidget {
  final LocationData location;

  const UpdateCard({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    final riskColor = switch (location.riskLevel) {
      RiskLevel.high => context.color.error,
      RiskLevel.moderate => context.color.warning,
      RiskLevel.low => context.color.success,
    };

    final riskLabel = switch (location.riskLevel) {
      RiskLevel.high => 'High Risk',
      RiskLevel.moderate => 'Moderate',
      RiskLevel.low => 'Low Risk',
    };

    return Container(
      decoration: BoxDecoration(
        color: context.color.onPrimary,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: riskColor.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: riskColor.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.network(
                    location.imageUrl,
                    height: 72.h,
                    width: 72.h,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      height: 72.h,
                      width: 72.h,
                      color: context.color.disabled.withValues(alpha: 0.2),
                      child: Icon(
                        Icons.location_city,
                        color: context.color.icon,
                        size: 28.r,
                      ),
                    ),
                  ),
                ),
                12.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              location.name,
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                                color: context.color.text.primary,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: riskColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              riskLabel,
                              style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w600,
                                color: riskColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      6.verticalSpace,
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 12.r,
                            color: context.color.icon,
                          ),
                          4.horizontalSpace,
                          Text(
                            location.zone,
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: context.color.icon,
                            ),
                          ),
                          12.horizontalSpace,
                          Icon(
                            Icons.people_outline,
                            size: 12.r,
                            color: context.color.icon,
                          ),
                          4.horizontalSpace,
                          Text(
                            '${location.cases} cases',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: context.color.icon,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      6.verticalSpace,
                      Text(
                        location.status,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.color.text.secondary,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      4.verticalSpace,
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 10.r,
                            color: context.color.icon.withValues(alpha: 0.7),
                          ),
                          4.horizontalSpace,
                          Text(
                            location.time,
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: context.color.icon.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.05);
  }
}
