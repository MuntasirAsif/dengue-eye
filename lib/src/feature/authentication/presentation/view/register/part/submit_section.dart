part of '../register_form.dart';

Widget _submitSection(
  BuildContext context,
  WidgetRef ref,
  AuthState state,
  _RegisterFormData data, {
  required VoidCallback onToggleTerms,
  required VoidCallback onSubmit,
}) {
  return Column(
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 24.r,
            width: 24.r,
            child: Checkbox(
              value: data.acceptTerms,
              onChanged: (v) => onToggleTerms(),
            ),
          ),
          8.horizontalSpace,
          Expanded(
            child: GestureDetector(
              onTap: onToggleTerms,
              child: Text.rich(
                TextSpan(
                  text: 'I will only submit photos I captured and '
                      'follow the ',
                  style: context.textStyle.bodyMedium,
                  children: [
                    TextSpan(
                      text: 'reporter code of conduct',
                      style: context.textStyle.bodyMedium.copyWith(
                        color: context.color.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: context.color.primary,
                      ),
                    ),
                    const TextSpan(text: '.'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      24.verticalSpace,
      SizedBox(
        height: 48.h,
        child: FilledButton(
          onPressed: state.isLoading ? null : onSubmit,
          child: state.isLoading
              ? const CustomLoadingIndicator()
              : Text(
                  'Create account',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.onPrimary,
                  ),
                ),
        ),
      ),
      20.verticalSpace,
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Already have an account? ',
            style: context.textStyle.bodyMedium,
          ),
          GestureDetector(
            onTap: () => context.go(RouteConst.login),
            child: Text(
              'Sign in',
              style: context.textStyle.bodyMedium.copyWith(
                color: context.color.primary,
                decoration: TextDecoration.underline,
                decorationColor: context.color.primary,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
