part of '../analysis_screen.dart';

extension _AnalysisBodyControls on _AnalysisBody {
  Widget _buildActionsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionLabel('What you can do'),
        DengueSoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ActionRow(
                icon: Icons.water_drop_outlined,
                text: detail.recommendedAction ??
                    'Remove any standing water you can safely reach',
              ),
              _ActionRow(
                icon: Icons.campaign_outlined,
                text:
                    'Tell neighbors to check their yards and rooftops',
              ),
              _ActionRow(
                icon: Icons.refresh_outlined,
                text:
                    'Re-check this spot in 2–3 days and report again if water comes back',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNextStepsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionLabel('What happens next'),
        DengueSoftCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.notifications_active_outlined,
                size: 14.r,
                color: context.color.primary,
              ),
              8.horizontalSpace,
              Expanded(
                child: Text(
                  "Operations can see your report now. A cleanup team will check the area if your risk tier is high or critical.",
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.color.text.secondary,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNearbySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        10.verticalSpace,
        const SectionLabel('Nearby in the last 500 m'),
        Row(
          children: [
            Expanded(
              child: MetricBox(
                value: (nearby?.nearbyReportsCount ?? 0).toString(),
                label: 'reports',
                helper: 'Other reports in the area',
              ),
            ),
            8.horizontalSpace,
            Expanded(
              child: MetricBox(
                value: (nearby?.activeClustersCount ?? 0).toString(),
                label: 'clusters',
                helper: 'Groups of related reports',
              ),
            ),
            8.horizontalSpace,
            Expanded(
              child: MetricBox(
                value: nearby?.outbreakProbability != null
                    ? '${((nearby!.outbreakProbability ?? 0) * 100).round()}%'
                    : '–',
                label: 'outbreak prob.',
                helper: 'How likely an outbreak is here',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildButtonRow1(BuildContext context) {
    return AnimatedSection(
      child: Row(
        children: [
          Expanded(
            child: SecondaryButton(
              label: notifying
                  ? 'Telling nearby…'
                  : 'Tell nearby reporters',
              icon: Icons.campaign_outlined,
              onPressed: notifying ? null : onNotify,
            ),
          ),
          8.horizontalSpace,
          Expanded(
            child: PrimaryButton(
              label: sharing ? 'Sharing…' : 'Share with operations',
              icon: Icons.share,
              onPressed: sharing ? null : onShare,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonRow2(BuildContext context) {
    return AnimatedSection(
      child: Row(
        children: [
          Expanded(
            child: SecondaryButton(
              label: 'Open on map',
              icon: Icons.map_outlined,
              onPressed: onOpenOnMap,
            ),
          ),
          8.horizontalSpace,
          Expanded(
            child: PrimaryButton(
              label: 'Send another report',
              icon: Icons.add_a_photo_outlined,
              onPressed: onSendAnother,
            ),
          ),
        ],
      ),
    );
  }
}
