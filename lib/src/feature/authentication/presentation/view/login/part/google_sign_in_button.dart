part of '../login_form.dart';

Widget _googleSignInButton(BuildContext context, WidgetRef ref) {
  return Consumer(
    builder: (context, ref, child) {
      final state = ref.watch(authNotifierProvider);
      return SizedBox(
        height: 44.h,
        child: OutlinedButton.icon(
          onPressed: state.isLoading
              ? null
              : () async {
                  final idToken =
                      await ref.read(googleAuthServiceProvider).getIdToken();
                  if (!context.mounted) return;
                  if (idToken == null) {
                    CustomToast.showError(
                      context,
                      title: 'Google sign-in',
                      description:
                          'Could not get a Google ID token. Check the Android client id configuration.',
                    );
                    return;
                  }
                  await ref
                      .read(authNotifierProvider.notifier)
                      .loginWithGoogle(idToken);
                  if (!context.mounted) return;
                  final auth = ref.read(authNotifierProvider);
                  if (auth.user != null) {
                    CustomToast.showSuccess(
                      context,
                      title: 'Welcome',
                      description: 'Signed in with Google',
                    );
                    context.go(RouteConst.report);
                  } else if (auth.error != null) {
                    CustomToast.showError(
                      context,
                      title: 'Error',
                      description: auth.error!,
                    );
                  }
                },
          icon: Icon(
            Icons.g_mobiledata,
            color: context.color.text.primary,
            size: 22.r,
          ),
          label: Text(
            'Continue with Google',
            style: TextStyle(
              color: context.color.text.primary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: context.color.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
        ),
      );
    },
  );
}
