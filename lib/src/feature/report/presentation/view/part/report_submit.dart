part of '../report_screen.dart';

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({required this.state, required this.onPressed});
  final ReportSubmissionState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final String label;
    final IconData icon;
    final bool enabled = onPressed != null;
    final bool isSubmitting = state.submission.stage == ReportStage.submitting;

    if (isSubmitting) {
      label = 'Sending your report…';
      icon = Icons.cloud_upload_outlined;
    } else if (state.image == null) {
      label = 'Add a photo to continue';
      icon = Icons.add_a_photo_outlined;
    } else if (state.gps == null) {
      label = state.gpsError != null ? 'Fix your location to continue' : 'Waiting for location…';
      icon = Icons.location_searching;
    } else {
      label = 'Send dengue report';
      icon = Icons.send_rounded;
    }

    return AnimatedSection(child: SizedBox(
      width: double.infinity,
      height: 50.h,
      child: FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: enabled ? context.color.primary : context.color.bgPanelSoft,
          foregroundColor: enabled ? context.color.onPrimary : context.color.text.tertiary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
            side: BorderSide(color: enabled ? context.color.accentBorder : context.color.borderSoft),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSubmitting) ...[
              SizedBox(
                width: 16.r,
                height: 16.r,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(context.color.onPrimary),
                ),
              ),
              8.horizontalSpace,
            ] else ...[
              Icon(icon, size: 16.r),
              8.horizontalSpace,
            ],
            Text(label, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    ));
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(child: DengueCard(
      borderColor: context.color.statusRed.withValues(alpha: 0.4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, color: context.color.statusRed, size: 18.r),
          10.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "We couldn't send the report",
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700, color: context.color.statusRed),
                ),
                4.verticalSpace,
                Text(message, style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
