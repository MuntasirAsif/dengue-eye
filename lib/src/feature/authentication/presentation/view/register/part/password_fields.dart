part of '../register_form.dart';

Widget _registerPasswordFields(
  BuildContext context,
  _RegisterFormData data,
  Widget Function(IconData) iconBadge,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Password',
        style: context.textStyle.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      10.verticalSpace,
      AppTextField(
        controller: data.passwordCtrl,
        obscureText: data.obscurePassword,
        enableToggleObscure: true,
        obscureIcon: const Icon(Icons.visibility_off),
        obscureIconOff: const Icon(Icons.visibility),
        hintText: 'At least 8 characters',
        prefixIcon: iconBadge(Icons.lock_outlined),
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(),
          FormBuilderValidators.minLength(8),
        ]),
        onChanged: (_) {},
      ),
      16.verticalSpace,
      Text(
        'Confirm password',
        style: context.textStyle.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      10.verticalSpace,
      AppTextField(
        controller: data.confirmCtrl,
        obscureText: data.obscureConfirm,
        enableToggleObscure: true,
        obscureIcon: const Icon(Icons.visibility_off),
        obscureIconOff: const Icon(Icons.visibility),
        hintText: 'Re-enter your password',
        prefixIcon: iconBadge(Icons.lock_outline),
        validator: (v) {
          if (v.isEmpty) {
            return 'Please confirm your password';
          }
          if (v != data.passwordCtrl.text) {
            return 'Passwords do not match';
          }
          return null;
        },
      ),
    ],
  );
}
