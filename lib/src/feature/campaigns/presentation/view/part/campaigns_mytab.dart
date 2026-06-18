part of '../campaigns_screen.dart';

final myCampaignsBundleProvider =
    FutureProvider.autoDispose<MyCampaignsBundle?>((ref) async {
  final repo = ref.watch(campaignsRepositoryProvider);
  return repo.fetchMyCampaignsBundle();
});

class _MyTab extends ConsumerWidget {
  const _MyTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(myCampaignsBundleProvider);
    return async.when(
      data: (bundle) {
        if (bundle == null) {
          return const _Empty(message: 'No campaigns yet.');
        }
        final created = bundle.created;
        final joined = bundle.joined;
        final managed = bundle.managed;
        final pending = bundle.pending;
        final rejected = bundle.rejected;
        if (created.isEmpty &&
            joined.isEmpty &&
            managed.isEmpty &&
            pending.isEmpty &&
            rejected.isEmpty) {
          return const _Empty(
              message: 'No campaigns yet. Join or create one.');
        }
        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(myCampaignsBundleProvider),
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            children: [
              if (created.isNotEmpty) ...[
                const SectionLabel('created by me'),
                for (final c in created) ...[
                  _CampaignCard(campaign: c),
                  10.verticalSpace,
                ],
              ],
              if (managed.isNotEmpty) ...[
                const SectionLabel('i manage'),
                for (final c in managed) ...[
                  _CampaignCard(campaign: c),
                  10.verticalSpace,
                ],
              ],
              if (joined.isNotEmpty) ...[
                const SectionLabel('joined'),
                for (final c in joined) ...[
                  _CampaignCard(campaign: c),
                  10.verticalSpace,
                ],
              ],
              if (pending.isNotEmpty) ...[
                const SectionLabel('pending requests'),
                for (final c in pending) ...[
                  _CampaignCard(campaign: c, isPending: true),
                  10.verticalSpace,
                ],
              ],
              if (rejected.isNotEmpty) ...[
                const SectionLabel('rejected'),
                for (final c in rejected) ...[
                  _CampaignCard(campaign: c, isPending: true),
                  10.verticalSpace,
                ],
              ],
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) =>
          _PublicErrorView(
            message: BackendError.fromException(e).message,
            onRetry: () => ref.invalidate(myCampaignsBundleProvider),
          ),
    );
  }
}
