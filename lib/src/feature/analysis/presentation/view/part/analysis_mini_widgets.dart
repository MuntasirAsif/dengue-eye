part of '../analysis_screen.dart';

class _ExplainedMetric extends StatelessWidget {
  const _ExplainedMetric({
    required this.value,
    required this.label,
    required this.helper,
    required this.valueColor,
  });

  final String value;
  final String label;
  final String helper;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              color: context.color.text.tertiary,
              letterSpacing: 0.4,
              fontWeight: FontWeight.w600,
            ),
          ),
          4.verticalSpace,
          Text(
            value,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: valueColor,
              height: 1.1,
            ),
          ),
          4.verticalSpace,
          Text(
            helper,
            style: TextStyle(
              fontSize: 10.sp,
              color: context.color.text.tertiary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 14.r,
              color: context.color.primary,
            ),
            8.horizontalSpace,
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.color.text.primary,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_off, color: context.color.statusRed, size: 36.r),
              10.verticalSpace,
              Text(
                "We couldn't load this report",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: context.color.text.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              6.verticalSpace,
              Text(
                "Check your internet connection, then try again. If the problem continues, the report may still be processing.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.color.text.secondary,
                  height: 1.5,
                ),
              ),
              12.verticalSpace,
              PrimaryButton(label: 'Try again', icon: Icons.refresh, onPressed: onRetry),
            ],
          ),
        ),
      ),
    );
  }
}
