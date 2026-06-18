part of '../campaigns_screen.dart';

class _PublicTab extends ConsumerWidget {
  const _PublicTab();

  static const List<({String value, String label})> sortOptions = [
    (value: 'newest', label: 'Newest'),
    (value: 'most_active', label: 'Most active'),
    (value: 'highest_contribution', label: 'Top contribution'),
    (value: 'most_members', label: 'Most members'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(_publicCampaignsProvider);
    final notifier = ref.read(_publicCampaignsProvider.notifier);

    return Column(
      children: [
        _sortBar(context, state.sort, notifier.setSort),
        Expanded(
          child: state.error != null && state.items.isEmpty
              ? _PublicErrorView(
                  message: state.error!,
                  onRetry: notifier.refresh,
                )
              : state.items.isEmpty && state.loading
                  ? const _PublicShimmer()
                  : state.items.isEmpty
                      ? const _Empty(message: 'No public campaigns yet.')
                      : RefreshIndicator(
                          onRefresh: notifier.refresh,
                          child: ListView.separated(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 6.h,
                            ),
                            itemCount:
                                state.items.length + (state.hasMore ? 1 : 0),
                            separatorBuilder: (_, _) => 10.verticalSpace,
                            itemBuilder: (_, i) {
                              if (i >= state.items.length) {
                                notifier.loadMore();
                                return const _LoadMoreSentinel();
                              }
                              return AnimatedCard(
                                child: _CampaignCard(campaign: state.items[i]),
                              );
                            },
                          ),
                        ),
        ),
      ],
    );
  }
}

Widget _sortBar(
  BuildContext context,
  String currentSort,
  void Function(String) onSelectSort,
) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
    alignment: Alignment.centerLeft,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Text(
            'Sort:',
            style: TextStyle(
              fontSize: 10.sp,
              color: context.color.text.tertiary,
              fontWeight: FontWeight.w600,
            ),
          ),
          8.horizontalSpace,
          for (final opt in _PublicTab.sortOptions)
            Padding(
              padding: EdgeInsets.only(right: 6.w),
              child: GestureDetector(
                onTap: () => onSelectSort(opt.value),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: currentSort == opt.value
                        ? context.color.primary.withValues(alpha: 0.18)
                        : context.color.bgPanelSoft,
                    borderRadius: BorderRadius.circular(999.r),
                    border: Border.all(
                      color: currentSort == opt.value
                          ? context.color.primary
                          : context.color.borderSoft,
                    ),
                  ),
                  child: Text(
                    opt.label,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: currentSort == opt.value
                          ? context.color.primary
                          : context.color.text.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
