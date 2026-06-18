part of '../login_form.dart';

Widget _emailField(BuildContext context, WidgetRef ref, TextEditingController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Email',
        style: context.textStyle.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      10.verticalSpace,
      TextFormField(
        controller: controller,
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(),
          FormBuilderValidators.email(),
        ]),
        style: TextStyle(color: context.color.text.primary, fontSize: 12.sp),
        decoration: InputDecoration(
          hintText: 'you@dengue.app',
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
          prefixIcon: Container(
            padding: EdgeInsets.all(const Dimensions().padding.p4.r),
            margin: EdgeInsets.all(const Dimensions().padding.p8.r),
            decoration: BoxDecoration(
              color: context.color.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.email_outlined, color: context.color.primary),
          ),
        ),
      ),
    ],
  );
}
