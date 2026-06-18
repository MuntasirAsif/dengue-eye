part of '../campaign_detail_screen.dart';

class _SuggestedActions extends StatelessWidget {
  const _SuggestedActions({required this.actions});

  final List<String> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionLabel('suggested actions'),
        Wrap(
          spacing: 6.w,
          runSpacing: 6.h,
          children: [
            for (final a in actions)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 6.w,
                  vertical: 3.h,
                ),
                decoration: BoxDecoration(
                  color: context.color.bgPanelSoft,
                  borderRadius: BorderRadius.circular(5.r),
                  border: Border.all(color: context.color.borderSoft),
                ),
                child: Text(
                  a,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: context.color.text.secondary,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
