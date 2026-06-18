part of '../reset_password_screen.dart';

Widget _headerSection(BuildContext context, bool hasToken) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      20.verticalSpace,
      Text(
        'Reset Password',
        style: context.textStyle.headingLarge.copyWith(
          color: context.color.primary,
        ),
      ),
      8.verticalSpace,
      Text(
        'Enter a new password to regain access to your account.',
        style: context.textStyle.bodyMedium,
      ),
      if (!hasToken) ...[
        16.verticalSpace,
        Container(
          padding: EdgeInsets.all(context.padding.p12.r),
          decoration: BoxDecoration(
            color: context.color.statusRedSoft,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: context.color.statusRed,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.error_outline,
                color: context.color.statusRed,
                size: 18.r,
              ),
              8.horizontalSpace,
              Expanded(
                child: Text(
                  'No reset token detected. Open the link from your email, or request a new reset link.',
                  style: context.textStyle.bodyMedium.copyWith(
                    color: context.color.statusRed,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ],
  );
}
