part of '../intelligence_screen.dart';

BadgeType _riskBadgeType(String? level) {
  switch ((level ?? '').toLowerCase()) {
    case 'critical':
      return BadgeType.critical;
    case 'high':
      return BadgeType.high;
    case 'moderate':
    case 'watch':
      return BadgeType.watch;
    case 'low':
      return BadgeType.low;
    default:
      return BadgeType.info;
  }
}

class _AnalysisCard extends ConsumerWidget {
  const _AnalysisCard({required this.item});
  final AnalysisAudioItem? item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(audioPlayerProvider);
    final playingUrl = audioState.playingUrl;
    final isPlaying = audioState.isPlaying;

    if (item == null) {
      return const _EmptyCard(message: 'No operational analysis available.');
    }
    final summary = item!.summaryEn ?? item!.summaryBn ?? 'No summary yet.';
    final bnReady = (item!.audioStatusBn ?? '').toLowerCase() == 'ready' &&
        item!.audioUrlBn != null;
    final bnResolving =
        (item!.audioStatusBn ?? '').toLowerCase() == 'resolving' ||
            (item!.audioStatusBn ?? '').toLowerCase() == 'pending' ||
            (item!.audioStatusBn ?? '').isEmpty;
    return AnimatedCard(
      child: DengueCard(
      borderColor: context.color.accentBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Operational analysis',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: context.color.text.primary,
                      ),
                    ),
                    4.verticalSpace,
                    Text(
                      summary,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: context.color.text.secondary,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              DengueBadge(
                label: item!.riskLevel ?? item!.forecastTrend ?? '—',
                type: _riskBadgeType(item!.riskLevel),
              ),
            ],
          ),
          9.verticalSpace,
          _AudioRow(
            label: 'Operational summary · EN',
            isPlaying:
                playingUrl == MediaUrlResolver.resolve(item!.audioUrlEn) &&
                    isPlaying,
            onPlay: item!.audioUrlEn == null
                ? null
                : () => ref
                    .read(audioPlayerProvider.notifier)
                    .togglePlay(item!.audioUrlEn),
            showScrubber:
                playingUrl == MediaUrlResolver.resolve(item!.audioUrlEn),
            position: audioState.position,
            duration: audioState.duration,
            onSeek: (pos) =>
                ref.read(audioPlayerProvider.notifier).seekTo(pos),
            lang: 'EN',
          ),
          9.verticalSpace,
          _AudioRow(
            label: bnReady
                ? 'Operational summary · BN'
                : (bnResolving
                    ? 'BN audio — generating…'
                    : 'BN audio — unavailable'),
            isPlaying:
                playingUrl == MediaUrlResolver.resolve(item!.audioUrlBn) &&
                    isPlaying,
            onPlay: bnReady
                ? () => ref
                    .read(audioPlayerProvider.notifier)
                    .togglePlay(item!.audioUrlBn)
                : null,
            lang: 'BN',
          ),
          9.verticalSpace,
          Row(
            children: [
              Expanded(
                child: MetricBox(
                  value:
                      (item!.affectedWardsCount ?? item!.affectedWardCount ?? 0)
                          .toString(),
                  label: 'affected wards',
                ),
              ),
              8.horizontalSpace,
              Expanded(
                child: MetricBox(
                  value: item!.topHotspotWard ?? item!.topHotspot ?? '—',
                  label: 'top hotspot',
                ),
              ),
            ],
          ),
          if (item!.structuredPayload.isNotEmpty) ...[
            12.verticalSpace,
            const SectionLabel('structured insights'),
            _StructuredPayloadView(payload: item!.structuredPayload),
          ],
        ],
      ),
      ),
    );
  }
}

class _StructuredPayloadView extends StatelessWidget {
  const _StructuredPayloadView({required this.payload});
  final Map<String, dynamic> payload;

  @override
  Widget build(BuildContext context) {
    if (payload.isEmpty) return const SizedBox.shrink();
    final entries = payload.entries.take(6).toList();
    return Wrap(
      spacing: 6.w,
      runSpacing: 6.h,
      children: [
        for (final e in entries)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: context.color.bgPanelSoft,
              borderRadius: BorderRadius.circular(6.r),
              border: Border.all(color: context.color.borderSoft),
            ),
            child: Text(
              '${e.key}: ${e.value}',
              style: TextStyle(
                fontSize: 10.sp,
                color: context.color.text.secondary,
                fontFamily: 'JetBrains Mono',
              ),
            ),
          ),
      ],
    );
  }
}
