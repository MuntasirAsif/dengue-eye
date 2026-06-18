part of '../login_form.dart';

Widget _rememberForgotRow(BuildContext context, WidgetRef ref) {
  return Row(
    children: [
      Consumer(
        builder: (context, ref, child) {
          return Checkbox(
            value: ref.watch(loginRememberMeProvider),
            onChanged: (value) {
              ref.read(loginRememberMeProvider.notifier).state = value ?? false;
            },
          );
        },
      ),
      Text('Remember me', style: context.textStyle.bodyMedium),
      const Spacer(),
      GestureDetector(
        onTap: () => context.go(RouteConst.forgotPassword),
        child: Text(
          'Forgot password?',
          style: context.textStyle.bodyMedium.copyWith(
            color: context.color.primary,
          ),
        ),
      ),
    ],
  );
}
