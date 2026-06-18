part of '../campaigns_screen.dart';

final _publicCampaignsProvider =
    StateNotifierProvider.autoDispose<_PublicCampaignsNotifier, PublicCampaignsState>(
  (ref) {
    final repo = ref.watch(campaignsRepositoryProvider);
    return _PublicCampaignsNotifier(repo);
  },
);

class PublicCampaignsState {
  final List<CampaignModel> items;
  final bool loading;
  final bool hasMore;
  final int offset;
  final String sort;
  final String? error;

  const PublicCampaignsState({
    this.items = const [],
    this.loading = false,
    this.hasMore = true,
    this.offset = 0,
    this.sort = 'newest',
    this.error,
  });

  PublicCampaignsState copyWith({
    List<CampaignModel>? items,
    bool? loading,
    bool? hasMore,
    int? offset,
    String? sort,
    String? error,
  }) {
    return PublicCampaignsState(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      hasMore: hasMore ?? this.hasMore,
      offset: offset ?? this.offset,
      sort: sort ?? this.sort,
      error: error,
    );
  }
}

class _PublicCampaignsNotifier extends StateNotifier<PublicCampaignsState> {
  _PublicCampaignsNotifier(this._repo) : super(const PublicCampaignsState()) {
    _loadMore();
  }

  final CampaignsRepository _repo;
  static const int _pageSize = 20;

  Future<void> _loadMore() async {
    if (state.loading || !state.hasMore) return;
    state = state.copyWith(loading: true);
    try {
      final page = await _repo.fetchPublicCampaigns(
        sort: state.sort,
        limit: _pageSize,
        offset: state.offset,
      );
      if (page == null) return;
      state = state.copyWith(
        items: [...state.items, ...page.items],
        hasMore: state.offset + page.items.length < page.total,
        offset: state.items.length + page.items.length,
        loading: false,
        error: null,
      );
    } catch (_) {
      state = state.copyWith(loading: false, error: 'Failed to load campaigns');
    }
  }

  Future<void> refresh() async {
    state = PublicCampaignsState(sort: state.sort);
    await _loadMore();
  }

  void loadMore() => _loadMore();

  void setSort(String sort) {
    state = PublicCampaignsState(sort: sort);
    _loadMore();
  }
}
