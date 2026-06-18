part of '../register_form.dart';

Widget _nameEmailFields(
  BuildContext context,
  _RegisterFormData data,
  Widget Function(IconData) iconBadge,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Display name',
        style: context.textStyle.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      10.verticalSpace,
      TextFormField(
        controller: data.nameCtrl,
        textCapitalization: TextCapitalization.words,
        validator: FormBuilderValidators.compose([
          FormBuilderValidators.required(),
          FormBuilderValidators.minLength(2),
        ]),
        style: TextStyle(color: context.color.text.primary, fontSize: 12.sp),
        decoration: InputDecoration(
          hintText: 'How should we credit your reports?',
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
          prefixIcon: iconBadge(Icons.badge_outlined),
        ),
      ),
      16.verticalSpace,
      Text(
        'Email',
        style: context.textStyle.bodyLarge.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      10.verticalSpace,
      TextFormField(
        controller: data.emailCtrl,
        keyboardType: TextInputType.emailAddress,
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
          prefixIcon: iconBadge(Icons.email_outlined),
        ),
      ),
    ],
  );
}
