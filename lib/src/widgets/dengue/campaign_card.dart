import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/static/theme/theme.dart';
import 'dengue_badge.dart';
import 'dengue_button.dart';
import 'action_tag.dart';

class CampaignCard extends StatelessWidget {
  const CampaignCard({
    super.key,
    required this.title,
    required this.location,
    this.badgeType = BadgeType.high,
    this.badgeLabel = 'high',
    this.description,
    this.joined,
    this.priority,
    this.ward,
    this.tags,
    this.buttonLabel = 'Join campaign',
    this.buttonIcon = Icons.group_add,
  });

  final String title;
  final String location;
  final BadgeType badgeType;
  final String badgeLabel;
  final String? description;
  final String? joined;
  final String? priority;
  final String? ward;
  final List<String>? tags;
  final String buttonLabel;
  final IconData buttonIcon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.color.bgShell,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.color.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(11.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                        location,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.color.text.secondary,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                DengueBadge(label: badgeLabel, type: badgeType),
              ],
            ),
          ),
          Container(height: 1, color: context.color.borderSoft),
          Padding(
            padding: EdgeInsets.all(11.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (description != null)
                  Text(
                    description!,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.color.text.secondary,
                      height: 1.45,
                    ),
                  ),
                if (joined != null || priority != null || ward != null) ...[
                  9.verticalSpace,
                  Row(
                    children: [
                      if (joined != null)
                        Expanded(
                          child: _miniMetric(context, joined!, 'joined'),
                        ),
                      if (priority != null)
                        Expanded(
                          child: _miniMetric(context, priority!, 'priority'),
                        ),
                      if (ward != null)
                        Expanded(
                          child: _miniMetric(context, ward!, 'ward'),
                        ),
                    ],
                  ),
                ],
                if (tags != null && tags!.isNotEmpty) ...[
                  8.verticalSpace,
                  TagRow(tags!),
                ],
                10.verticalSpace,
                PrimaryButton(
                  label: buttonLabel,
                  icon: buttonIcon,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniMetric(BuildContext context, String value, String label) {
    return Container(
      margin: EdgeInsets.only(right: 8.w),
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
              color: context.color.text.primary,
              fontFamily: 'JetBrains Mono',
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              height: 1,
            ),
          ),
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
