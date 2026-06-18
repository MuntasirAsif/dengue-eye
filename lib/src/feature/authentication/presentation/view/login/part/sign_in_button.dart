part of '../login_form.dart';

Widget _signInButton(
  BuildContext context,
  WidgetRef ref,
  GlobalKey<FormState> formKey,
  TextEditingController emailController,
  TextEditingController passwordController,
) {
  return Consumer(
    builder: (context, ref, child) {
      final state = ref.watch(authNotifierProvider);
      return SizedBox(
        height: 48.h,
        child: FilledButton(
          onPressed: state.isLoading
              ? null
              : () async {
                  if (!formKey.currentState!.validate()) return;
                  await ref
                      .read(authNotifierProvider.notifier)
                      .login(emailController.text.trim(), passwordController.text);
                  if (!context.mounted) return;
                  final auth = ref.read(authNotifierProvider);
                  if (auth.user != null) {
                    CustomToast.showSuccess(
                      context,
                      title: 'Welcome',
                      description: 'Login successful',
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
          child: state.isLoading
              ? const CustomLoadingIndicator()
              : Text(
                  'Sign in',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.onPrimary,
                  ),
                ),
        ),
      );
    },
  );
}
