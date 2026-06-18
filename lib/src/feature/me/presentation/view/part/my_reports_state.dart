part of '../my_reports_screen.dart';

final _myReportsProvider =
    StateNotifierProvider.autoDispose<_MyReportsNotifier, MyReportsState>((ref) {
  final repo = ref.watch(reportRepositoryProvider);
  return _MyReportsNotifier(repo);
});

class MyReportsState {
  final List<MyReportItem> items;
  final bool loading;
  final bool hasMore;
  final int offset;
  final String? status;
  final String? riskTier;
  final String? error;

  const MyReportsState({
    this.items = const [],
    this.loading = false,
    this.hasMore = true,
    this.offset = 0,
    this.status,
    this.riskTier,
    this.error,
  });

  bool get hasActiveFilter => status != null || riskTier != null;

  MyReportsState copyWith({
    List<MyReportItem>? items,
    bool? loading,
    bool? hasMore,
    int? offset,
    String? status,
    String? riskTier,
    String? error,
  }) {
    return MyReportsState(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      hasMore: hasMore ?? this.hasMore,
      offset: offset ?? this.offset,
      status: status ?? this.status,
      riskTier: riskTier ?? this.riskTier,
      error: error,
    );
  }
}

class _MyReportsNotifier extends StateNotifier<MyReportsState> {
  _MyReportsNotifier(this._repo) : super(const MyReportsState()) {
    _loadMore();
  }

  final ReportRepository _repo;
  static const int _pageSize = 20;

  Future<void> _loadMore() async {
    if (state.loading || !state.hasMore) return;
    state = state.copyWith(loading: true);
    try {
      final page = await _repo.fetchMyReports(
        limit: _pageSize,
        offset: state.offset,
        status: state.status,
        riskTier: state.riskTier,
      );
      state = state.copyWith(
        items: [...state.items, ...page.items],
        hasMore: page.hasMore || page.items.length >= _pageSize,
        offset: state.items.length + page.items.length,
        loading: false,
        error: null,
      );
    } catch (_) {
      state = state.copyWith(loading: false, error: 'Failed to load reports');
    }
  }

  Future<void> refresh() async {
    state = MyReportsState(
      status: state.status,
      riskTier: state.riskTier,
    );
    await _loadMore();
  }

  void loadMore() => _loadMore();

  void setFilter({
    String? status,
    String? riskTier,
  }) {
    state = MyReportsState(
      status: status,
      riskTier: riskTier,
    );
    _loadMore();
  }

  void resetFilters() {
    if (!state.hasActiveFilter) return;
    state = const MyReportsState();
    _loadMore();
  }
}
