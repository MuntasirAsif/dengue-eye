part of '../me_screen.dart';

class _MeBody extends ConsumerWidget {
  const _MeBody({
    required this.avatarVersion,
    required this.onAvatarTap,
    required this.onSignOut,
  });

  final int avatarVersion;
  final VoidCallback? onAvatarTap;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authNotifierProvider);
    final user = auth.user;
    final uploading = ref.watch(avatarUploadingProvider);
    final contributionAsync = ref.watch(_contributionsProvider);
    final activityAsync = ref.watch(_activityProvider);
    final myReportsAsync = ref.watch(_myReportsProvider);
    final myCampaignsAsync = ref.watch(_myCampaignsCountProvider);

    final baseUrl =
        MediaUrlResolver.resolve(user?.avatarThumbnailUrl) ??
        MediaUrlResolver.resolve(user?.avatarUrl);
    final avatarUrl = baseUrl != null ? '$baseUrl?_v=$avatarVersion' : null;
    final displayName = user?.displayName ?? 'Field reporter';
    final email = user?.email ?? '—';
    final initials = displayName.isNotEmpty
        ? displayName[0].toUpperCase()
        : 'F';

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _ProfileHeader(
          user: user,
          avatarUrl: avatarUrl,
          initials: initials,
          displayName: displayName,
          email: email,
          uploading: uploading,
          onAvatarTap: uploading ? null : onAvatarTap,
          score: contributionAsync.maybeWhen(
            data: (s) => s?.contributionScore ?? 0,
            orElse: () => 0,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              contributionAsync.when(
                data: (stats) => _KeyStatsRow(stats: stats),
                loading: () => const _StatsShimmer(),
                error: (e, _) => _ErrorCard(
                  message: BackendError.fromException(e).message,
                ),
              ),
              14.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.note_alt_outlined,
                      label: 'My reports',
                      count: myReportsAsync.maybeWhen(
                        data: (p) => p?.total ?? p?.items.length ?? 0,
                        orElse: () => 0,
                      ),
                      onTap: () => context.push(RouteConst.myReports),
                    ),
                  ),
                  10.horizontalSpace,
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.flag_outlined,
                      label: 'My campaigns',
                      count: myCampaignsAsync.maybeWhen(
                        data: (b) =>
                            (b?.created.length ?? 0) + (b?.joined.length ?? 0),
                        orElse: () => 0,
                      ),
                      onTap: () {
                        final bundle = myCampaignsAsync.valueOrNull;
                        context.push(
                          '${RouteConst.myCampaigns}?'
                          'created=${bundle?.created.length ?? 0}&'
                          'joined=${bundle?.joined.length ?? 0}&'
                          'managed=${bundle?.managed.length ?? 0}&'
                          'pending=${bundle?.pending.length ?? 0}&'
                          'rejected=${bundle?.rejected.length ?? 0}',
                        );
                      },
                    ),
                  ),
                ],
              ),
              if (user != null) ...[
                16.verticalSpace,
                const SectionLabel('PROFILE'),
                _ProfileCard(user: user),
              ],
              16.verticalSpace,
              const SectionLabel('RECENT ACTIVITY'),
              activityAsync.when(
                data: (items) => Column(
                  children: [
                    if (items.isEmpty)
                      const _EmptyActivity()
                    else ...[
                      DengueCard(
                        child: Column(
                          children: [
                            for (var i = 0; i < items.length; i++) ...[
                              _ActivityItemView(item: items[i]),
                              if (i < items.length - 1)
                                Divider(
                                  color: context.color.borderSoft,
                                  height: 18,
                                ),
                            ],
                          ],
                        ),
                      ),
                      8.verticalSpace,
                      Align(
                        alignment: Alignment.center,
                        child: TextButton(
                          onPressed: () =>
                              context.push(RouteConst.myActivity),
                          child: Text(
                            'See all activity',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: context.color.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                loading: () => const _ActivityShimmer(),
                error: (e, _) => _ErrorCard(
                  message: BackendError.fromException(e).message,
                ),
              ),
              16.verticalSpace,
              _SignOutBtn(onPressed: onSignOut),
            ],
          ),
        ),
      ],
    );
  }
}
