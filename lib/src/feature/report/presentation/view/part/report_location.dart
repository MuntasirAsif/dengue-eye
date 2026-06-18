part of '../report_screen.dart';

class _LocationCard extends StatelessWidget {
  const _LocationCard({required this.state, required this.onRefresh, required this.onOpenSettings});
  final ReportSubmissionState state;
  final VoidCallback onRefresh;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final fix = state.gps;
    final loading = state.gpsLoading;
    final needsAction = state.gpsError != null && fix == null;
    final canOpenSettings = state.gpsFailure != null &&
        (state.gpsFailure == GpsFailureReason.serviceOff ||
            state.gpsFailure == GpsFailureReason.permissionDenied ||
            state.gpsFailure == GpsFailureReason.permissionDeniedForever);

    final IconData icon;
    final String headline;
    final String subline;
    final BadgeType badgeType;
    final String badgeLabel;

    if (loading) {
      icon = Icons.location_searching;
      headline = 'Finding your location…';
      subline = 'This usually takes a few seconds outdoors';
      badgeType = BadgeType.watch;
      badgeLabel = 'searching';
    } else if (fix != null) {
      icon = Icons.location_on;
      headline = 'Your location is locked';
      final accuracyLabel = ReportErrorMessages.forGpsAccuracy(fix.accuracyMeters);
      final wardLabel = fix.wardNo != null
          ? 'Ward preview: ${fix.wardName ?? fix.wardNo}'
          : 'Ward preview unavailable for this point';
      subline = '$accuracyLabel\n$wardLabel';
      badgeType = BadgeType.low;
      badgeLabel = 'locked';
    } else if (needsAction) {
      icon = Icons.location_off;
      headline = "We couldn't get your location";
      subline = state.gpsError!;
      badgeType = BadgeType.critical;
      badgeLabel = 'action needed';
    } else {
      icon = Icons.location_on_outlined;
      headline = 'Location not yet checked';
      subline = 'Tap the button to fetch your GPS';
      badgeType = BadgeType.info;
      badgeLabel = 'idle';
    }

    return AnimatedSection(child: DengueCard(
      borderColor: needsAction
          ? context.color.statusRed.withValues(alpha: 0.4)
          : (fix != null ? context.color.accentBorder : context.color.border),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, color: context.color.primary, size: 18.r),
              8.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      headline,
                      style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600, color: context.color.text.primary),
                    ),
                    2.verticalSpace,
                    Text(subline, style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.4)),
                  ],
                ),
              ),
              if (loading)
                SizedBox(width: 18.r, height: 18.r, child: const CircularProgressIndicator(strokeWidth: 2))
              else
                DengueBadge(
                  label: badgeLabel,
                  icon: fix != null
                      ? Icons.check
                      : (needsAction ? Icons.error_outline : Icons.location_on_outlined),
                  type: badgeType,
                ),
            ],
          ),
          if (fix != null) ...[
            8.verticalSpace,
            Text(
              '${fix.latitude.toStringAsFixed(5)}, ${fix.longitude.toStringAsFixed(5)}',
              style: TextStyle(fontSize: 10.sp, color: context.color.text.tertiary, fontFamily: 'JetBrains Mono'),
            ),
          ],
          10.verticalSpace,
          Row(
            children: [
              Expanded(
                child: needsAction
                    ? PrimaryButton(label: 'Try again', icon: Icons.refresh, onPressed: onRefresh)
                    : SecondaryButton(
                        label: loading
                            ? 'Refreshing…'
                            : (fix != null ? 'Refresh location' : 'Get my location'),
                        icon: Icons.my_location,
                        onPressed: loading ? null : onRefresh,
                      ),
              ),
              if (canOpenSettings) ...[
                8.horizontalSpace,
                Expanded(
                  child: PrimaryButton(
                    label: 'Open settings',
                    icon: Icons.settings_outlined,
                    onPressed: onOpenSettings,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    ));
  }
}
