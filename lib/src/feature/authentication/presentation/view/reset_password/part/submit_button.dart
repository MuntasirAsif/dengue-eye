part of '../reset_password_screen.dart';

Widget _submitButton(
  BuildContext context,
  PasswordRecoveryState state,
  bool hasToken, {
  required VoidCallback onSubmit,
}) {
  return SizedBox(
    width: double.infinity,
    height: 48.h,
    child: FilledButton(
      onPressed: (state.isLoading || !hasToken) ? null : onSubmit,
      child: state.isLoading
          ? const CustomLoadingIndicator()
          : Text(
              'Update password',
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: context.color.onPrimary,
              ),
            ),
    ),
  );
}
