part of '../login_form.dart';

Widget _passwordField(BuildContext context, WidgetRef ref, TextEditingController controller) {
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
      Consumer(
        builder: (context, ref, child) {
          final obscureText = ref.watch(loginObscurePasswordProvider);
          return AppTextField(
            prefixIcon: Container(
              padding: EdgeInsets.all(const Dimensions().padding.p4.r),
              margin: EdgeInsets.all(const Dimensions().padding.p8.r),
              decoration: BoxDecoration(
                color: context.color.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.lock_outlined,
                color: context.color.primary,
              ),
            ),
            controller: controller,
            obscureText: obscureText,
            hintText: 'Enter your password',
            enableToggleObscure: true,
            obscureIcon: const Icon(Icons.visibility_off),
            obscureIconOff: const Icon(Icons.visibility),
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(),
              FormBuilderValidators.minLength(6),
            ]),
          );
        },
      ),
    ],
  );
}
