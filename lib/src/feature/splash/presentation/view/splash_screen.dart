import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/cache/secure_token_store.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../authentication/presentation/view_model/login_view_model.dart';
import '../../../../widgets/custom_loading_indicator.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _decideRoute());
  }

  Future<void> _decideRoute() async {
    final secure = ref.read(secureTokenStoreProvider);
    final hasToken = (await secure.getAccessToken() ?? '').isNotEmpty;

    if (!hasToken) {
      if (mounted) context.go(RouteConst.login);
      return;
    }

    await ref.read(authNotifierProvider.notifier).restoreSession();
    if (!mounted) return;

    final user = ref.read(authNotifierProvider).user;
    context.go(user != null ? RouteConst.report : RouteConst.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
                  width: 188.r,
                  height: 188.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.color.accentSoft,
                    border: Border.all(
                      color: context.color.accentBorder,
                      width: 2.r,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(90.r),
                    child: Image.asset(
                      'assets/images/app_logo.png',
                      width: 120.r,
                      height: 120.r,
                      fit: BoxFit.contain,
                    ),
                  ),
                )
                .animate()
                .fadeIn(duration: 400.ms)
                .scale(begin: const Offset(0.8, 0.8))
                .then()
                .animate()
                .shimmer(
                  duration: 2000.ms,
                  color: context.color.primary.withValues(alpha: 0.08),
                ),
            20.verticalSpace,
            Text(
              'Field dengue intelligence',
              style: context.textStyle.bodyMedium.copyWith(
                color: context.color.text.secondary,
              ),
            ).animate().fadeIn(duration: 400.ms, delay: 250.ms),
            32.verticalSpace,
            const CustomLoadingIndicator().animate().fadeIn(
              duration: 400.ms,
              delay: 400.ms,
            ),
          ],
        ),
      ),
    );
  }
}
