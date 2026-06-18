part of '../intelligence_screen.dart';

class _NewsCard extends ConsumerWidget {
  const _NewsCard({required this.item});
  final NewsItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(audioPlayerProvider);
    final summary = item.summary ?? item.summaryEn ?? item.summaryBn ?? '';
    final tags = item.tags.isNotEmpty
        ? item.tags
        : (item.ward != null ? [item.ward!] : const <String>[]);
    return AnimatedSection(
      child: DengueCard(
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
                        item.title ?? 'News update',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: context.color.text.primary,
                          height: 1.25,
                        ),
                      ),
                      4.verticalSpace,
                      Text(
                        summary,
                        maxLines: 3,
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
                  label: item.severity ?? 'info',
                  type: switch ((item.severity ?? '').toLowerCase()) {
                    'critical' => BadgeType.critical,
                    'high' => BadgeType.high,
                    'watch' => BadgeType.watch,
                    'low' => BadgeType.low,
                    _ => BadgeType.info,
                  },
                ),
              ],
            ),
            8.verticalSpace,
            TagRow(tags),
            8.verticalSpace,
            _AudioRow(
              label: 'News brief · EN',
              isPlaying:
                  audioState.playingUrl ==
                          MediaUrlResolver.resolve(item.audioUrlEn) &&
                      audioState.isPlaying,
              onPlay: item.audioUrlEn == null
                  ? null
                  : () => ref
                      .read(audioPlayerProvider.notifier)
                      .togglePlay(item.audioUrlEn),
              lang: 'EN',
            ),
          ],
        ),
      ),
    );
  }
}

class _SuggestionCard extends ConsumerWidget {
  const _SuggestionCard({required this.item, this.showCreateCta = true});
  final CampaignSuggestion item;
  final bool showCreateCta;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final converting = ref.watch(_convertingProvider(item.id));
    return AnimatedSection(
      child: DengueCard(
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
                        item.title ?? 'Suggested campaign',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: context.color.text.primary,
                          height: 1.25,
                        ),
                      ),
                      4.verticalSpace,
                      Text(
                        item.ward != null
                            ? '${item.ward} · priority ${(item.priorityScore ?? 0).toStringAsFixed(2)}'
                            : 'Priority ${(item.priorityScore ?? 0).toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.color.text.secondary,
                        ),
                      ),
                      6.verticalSpace,
                      Text(
                        item.description ?? item.summaryEn ?? '',
                        maxLines: 3,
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
                  label: item.targetRisk ?? 'watch',
                  type: switch ((item.targetRisk ?? '').toLowerCase()) {
                    'critical' => BadgeType.critical,
                    'high' => BadgeType.high,
                    'moderate' || 'watch' => BadgeType.watch,
                    'low' => BadgeType.low,
                    _ => BadgeType.info,
                  },
                ),
              ],
            ),
            if (item.suggestedActions.isNotEmpty) ...[
              8.verticalSpace,
              TagRow(item.suggestedActions),
            ],
            10.verticalSpace,
            if (showCreateCta)
              PrimaryButton(
                label: converting ? 'Creating campaign…' : 'Create this campaign',
                icon: Icons.campaign_outlined,
                onPressed:
                    converting ? null : () => _convertToCampaign(context, ref, item.id),
              )
            else
              SecondaryButton(
                label: 'Open campaign',
                icon: Icons.open_in_new,
                onPressed: () =>
                    context.push('${RouteConst.campaignDetail}?id=${item.id}'),
              ),
          ],
        ),
      ),
    );
  }
}

Future<void> _convertToCampaign(
  BuildContext context,
  WidgetRef ref,
  String suggestionId,
) async {
  ref.read(_convertingProvider(suggestionId).notifier).state = true;
  try {
    final repo = ref.read(campaignsRepositoryProvider);
    final created = await repo.createFromAiSuggestion(suggestionId);
    if (!context.mounted) return;
    if (created != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Campaign "${created.title ?? 'created'}" is live')),
      );
      ref.invalidate(_aiSuggestedCampaignsProvider);
      context.push('${RouteConst.campaignDetail}?id=${created.id}');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not create campaign')),
      );
    }
  } finally {
    if (context.mounted) {
      ref.read(_convertingProvider(suggestionId).notifier).state = false;
    }
  }
}
