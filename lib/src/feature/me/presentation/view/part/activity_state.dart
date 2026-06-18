part of '../activity_screen.dart';

final _activityPageProvider =
    StateNotifierProvider.autoDispose<_ActivityNotifier, _ActivityState>((ref) {
  final repo = ref.watch(meRepositoryProvider);
  return _ActivityNotifier(repo);
});

class _ActivityState {
  final List<ActivityItem> items;
  final bool loading;
  final bool hasMore;
  final int offset;
  final String? error;

  const _ActivityState({
    this.items = const [],
    this.loading = false,
    this.hasMore = true,
    this.offset = 0,
    this.error,
  });

  _ActivityState copyWith({
    List<ActivityItem>? items,
    bool? loading,
    bool? hasMore,
    int? offset,
    String? error,
  }) {
    return _ActivityState(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      hasMore: hasMore ?? this.hasMore,
      offset: offset ?? this.offset,
      error: error,
    );
  }
}

class _ActivityNotifier extends StateNotifier<_ActivityState> {
  _ActivityNotifier(this._repo) : super(const _ActivityState()) {
    _loadMore();
  }

  final MeRepository _repo;
  static const int _pageSize = 20;

  Future<void> _loadMore() async {
    if (state.loading || !state.hasMore) return;
    state = state.copyWith(loading: true);
    try {
      final items = await _repo.fetchActivity(
        limit: _pageSize,
        offset: state.offset,
      );
      state = state.copyWith(
        items: [...state.items, ...items],
        hasMore: items.length >= _pageSize,
        offset: state.items.length + items.length,
        loading: false,
        error: null,
      );
    } catch (_) {
      state = state.copyWith(loading: false, error: 'Failed to load activity');
    }
  }

  Future<void> refresh() async {
    state = const _ActivityState();
    await _loadMore();
  }

  void loadMore() => _loadMore();
}
