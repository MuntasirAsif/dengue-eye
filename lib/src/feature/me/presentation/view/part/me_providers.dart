part of '../me_screen.dart';

final _contributionsProvider = FutureProvider.autoDispose<ContributionStats?>((ref) async {
  final repo = ref.watch(meRepositoryProvider);
  return repo.fetchContributions();
});

final _activityProvider = FutureProvider.autoDispose<List<ActivityItem>>((ref) async {
  final repo = ref.watch(meRepositoryProvider);
  return repo.fetchActivity(limit: 6);
});

final _myReportsProvider = FutureProvider.autoDispose<MyReportsPage?>((ref) async {
  final repo = ref.watch(reportRepositoryProvider);
  return repo.fetchMyReports();
});

final _myCampaignsCountProvider = FutureProvider.autoDispose<MyCampaignsBundle?>((ref) async {
  return ref.watch(myCampaignsBundleProvider.future);
});

String _shortTime(String iso) {
  try {
    final dt = DateTime.parse(iso).toLocal();
    return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  } catch (_) {
    return iso;
  }
}
