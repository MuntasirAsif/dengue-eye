part of '../reset_password_screen.dart';

Widget _resetPasswordFields(
  BuildContext context,
  _ResetPasswordData data,
  Widget Function(IconData) iconBadge, {
  required bool hasToken,
  required VoidCallback onToggleObscurePassword,
  required VoidCallback onToggleObscureConfirm,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      32.verticalSpace,
      Text(
        'New password',
        style: context.textStyle.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      10.verticalSpace,
      TextFormField(
        controller: data.passwordCtrl,
        obscureText: data.obscurePassword,
        enabled: hasToken,
        textInputAction: TextInputAction.next,
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(),
          FormBuilderValidators.minLength(8),
        ]),
        style: TextStyle(
          color: context.color.text.primary,
          fontSize: 12.sp,
        ),
        decoration: InputDecoration(
          hintText: 'At least 8 characters',
          filled: true,
          fillColor: context.color.bgPanelSoft,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: context.color.borderSoft),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: context.color.borderSoft),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: context.color.primary),
          ),
          prefixIcon: iconBadge(Icons.lock_outlined),
          suffixIcon: IconButton(
            onPressed: onToggleObscurePassword,
            icon: Icon(
              data.obscurePassword
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: context.color.text.secondary,
            ),
          ),
        ),
        onChanged: (_) {},
      ),
      16.verticalSpace,
      Text(
        'Confirm new password',
        style: context.textStyle.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      10.verticalSpace,
      TextFormField(
        controller: data.confirmCtrl,
        obscureText: data.obscureConfirm,
        enabled: hasToken,
        textInputAction: TextInputAction.done,
        validator: (v) {
          if (v == null || v.isEmpty) {
            return 'Please confirm your new password';
          }
          if (v != data.passwordCtrl.text) {
            return 'Passwords do not match';
          }
          return null;
        },
        style: TextStyle(
          color: context.color.text.primary,
          fontSize: 12.sp,
        ),
        decoration: InputDecoration(
          hintText: 'Re-enter your new password',
          filled: true,
          fillColor: context.color.bgPanelSoft,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: context.color.borderSoft),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: context.color.borderSoft),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: context.color.primary),
          ),
          prefixIcon: iconBadge(Icons.lock_outline),
          suffixIcon: IconButton(
            onPressed: onToggleObscureConfirm,
            icon: Icon(
              data.obscureConfirm
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: context.color.text.secondary,
            ),
          ),
        ),
      ),
    ],
  );
}
