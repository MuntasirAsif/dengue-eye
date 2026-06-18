part of '../processing_screen.dart';

class _ProcessingAppBar extends StatelessWidget {
  const _ProcessingAppBar({required this.reportId, required this.failed});

  final String? reportId;
  final bool failed;

  @override
  Widget build(BuildContext context) {
    return AnimatedSectionX(child: Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
      decoration: BoxDecoration(
        color: context.color.scaffoldBackground.withValues(alpha: 0.96),
        border: Border(bottom: BorderSide(color: context.color.borderSoft)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: Icon(Icons.arrow_back, color: context.color.text.primary),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  failed ? 'Report could not be reviewed' : 'Reviewing your report',
                  style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600, color: context.color.text.primary),
                ),
                Text(
                  reportId != null ? 'Report ${_shortId(reportId!)}' : 'Real-time updates from the analysis team',
                  style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary),
                ),
              ],
            ),
          ),
          DengueBadge(
            label: failed ? 'rejected' : 'live',
            icon: failed ? Icons.error_outline : Icons.bolt,
            type: failed ? BadgeType.critical : BadgeType.watch,
          ),
        ],
      ),
    ));
  }
}

class _WhatToExpectCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSection(child: DengueSoftCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.access_time_outlined, size: 14.r, color: context.color.primary),
          8.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What to expect',
                  style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: context.color.text.primary),
                ),
                4.verticalSpace,
                Text(
                  "This usually takes 1–2 minutes. The AI reviews your photo, matches your ward, and assigns a risk score so operations can prioritize cleanup.",
                  style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}

class _FailureCard extends StatelessWidget {
  const _FailureCard({required this.message, required this.onRetake});
  final String message;
  final VoidCallback onRetake;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(child: DengueCard(
      borderColor: context.color.statusRed.withValues(alpha: 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline, color: context.color.statusRed, size: 18.r),
              10.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "We couldn't review this report",
                      style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w700, color: context.color.statusRed),
                    ),
                    4.verticalSpace,
                    Text(message, style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
          12.verticalSpace,
          Row(
            children: [
              Expanded(child: PrimaryButton(label: 'Take a new photo', icon: Icons.add_a_photo_outlined, onPressed: onRetake)),
            ],
          ),
        ],
      ),
    ));
  }
}

class _StayInfoCard extends StatelessWidget {
  const _StayInfoCard();

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(child: DengueSoftCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 14.r, color: context.color.statusAmber),
          8.horizontalSpace,
          Expanded(
            child: Text(
              "We'll move to your results automatically when the analysis is done. You can leave this screen and come back — the report keeps processing in the background.",
              style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.5),
            ),
          ),
        ],
      ),
    ));
  }
}
