part of 'part_of.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final navigatorKey = ref.watch(navigatorKeyProvider);
  final refreshListenable = ref.watch(goRouterRefreshProvider);

  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RouteConst.splash,
    refreshListenable: refreshListenable,
    redirect: (context, state) async {
      final secure = ref.read(secureTokenStoreProvider);
      final access = await secure.getAccessToken();
      final loggedIn = (access ?? '').isNotEmpty;
      final loc = state.matchedLocation;

      final atSplash = loc == RouteConst.splash;
      if (atSplash) return null;

      const authPaths = <String>{
        RouteConst.login,
        RouteConst.register,
        RouteConst.forgotPassword,
        RouteConst.resetPassword,
      };
      final atAuth = authPaths.contains(loc);

      if (!loggedIn) {
        return atAuth ? null : RouteConst.login;
      }
      if (atAuth) return RouteConst.report;
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: RouteConst.splash,
        pageBuilder: (context, state) => buildTransitionPage(
          child: const SplashScreen(),
          key: state.pageKey,

        ),
      ),
      GoRoute(
        path: RouteConst.login,
        pageBuilder: (context, state) => buildTransitionPage(
          child: const LoginScreen(),
          key: state.pageKey,

        ),
      ),
      GoRoute(
        path: RouteConst.register,
        pageBuilder: (context, state) => buildTransitionPage(
          child: const RegisterScreen(),
          key: state.pageKey,

        ),
      ),
      GoRoute(
        path: RouteConst.forgotPassword,
        pageBuilder: (context, state) => buildTransitionPage(
          child: const ForgotPasswordScreen(),
          key: state.pageKey,

        ),
      ),
      GoRoute(
        path: RouteConst.resetPassword,
        pageBuilder: (context, state) => buildTransitionPage(
          child: ResetPasswordScreen(token: state.uri.queryParameters['token']),
          key: state.pageKey,

        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppBottomNavBar(
            key: GlobalObjectKey('bottom-nav-${state.hashCode}'),
            navigationShell: navigationShell,
          );
        },
        branches: bottomBranches,
      ),
      GoRoute(
        path: RouteConst.processing,
        builder: (context, state) {
          final id = state.uri.queryParameters['id'];
          return ProcessingScreen(reportId: id);
        },
      ),
      GoRoute(
        path: RouteConst.analysis,
        builder: (context, state) {
          final id = state.uri.queryParameters['id'];
          return AnalysisScreen(reportId: id);
        },
      ),
      GoRoute(
        path: RouteConst.reportDetail,
        builder: (context, state) {
          final id = state.uri.queryParameters['id'];
          return ReportDetailScreen(reportId: id);
        },
      ),
      GoRoute(
        path: RouteConst.campaignDetail,
        builder: (context, state) {
          final id = state.uri.queryParameters['id'];
          return CampaignDetailScreen(campaignId: id);
        },
      ),
      GoRoute(
        path: RouteConst.createCampaign,
        builder: (context, state) => const CreateCampaignScreen(),
      ),
      GoRoute(
        path: RouteConst.myReports,
        pageBuilder: (context, state) => buildTransitionPage(
          child: const MyReportsScreen(),
          key: state.pageKey,

        ),
      ),
      GoRoute(
        path: RouteConst.myCampaigns,
        pageBuilder: (context, state) => buildTransitionPage(
          child: const MyCampaignsScreen(),
          key: state.pageKey,

        ),
      ),
      GoRoute(
        path: RouteConst.myActivity,
        pageBuilder: (context, state) => buildTransitionPage(
          child: const ActivityScreen(),
          key: state.pageKey,

        ),
      ),
    ],
  );
});

List<StatefulShellBranch> bottomBranches = [
  StatefulShellBranch(
    routes: [
      GoRoute(
        path: RouteConst.report,
        builder: (context, state) => const ReportScreen(),
      ),
    ],
  ),
  StatefulShellBranch(
    routes: [
      GoRoute(
        path: RouteConst.intel,
        builder: (context, state) => const IntelligenceScreen(),
      ),
    ],
  ),
  StatefulShellBranch(
    routes: [
      GoRoute(
        path: RouteConst.map,
        builder: (context, state) => const MapScreen(),
      ),
    ],
  ),
  StatefulShellBranch(
    routes: [
      GoRoute(
        path: RouteConst.campaigns,
        builder: (context, state) => const CampaignsScreen(),
      ),
    ],
  ),
  StatefulShellBranch(
    routes: [
      GoRoute(
        path: RouteConst.me,
        builder: (context, state) => const MeScreen(),
      ),
    ],
  ),
];
