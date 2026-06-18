part of '../report_screen.dart';

class _FriendlyField extends StatelessWidget {
  const _FriendlyField({
    required this.label,
    required this.controller,
    required this.onChanged,
    required this.placeholder,
    required this.helper,
    this.maxLength,
    this.minLines = 1,
    this.maxLines = 1,
  });

  final String label;
  final String helper;
  final String placeholder;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final int? maxLength;
  final int minLines;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600, color: context.color.text.primary),
            ),
            6.horizontalSpace,
            Text(
              'optional',
              style: TextStyle(fontSize: 10.sp, color: context.color.text.tertiary, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        4.verticalSpace,
        Text(helper, style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.4)),
        8.verticalSpace,
        TextField(
          controller: controller,
          onChanged: onChanged,
          maxLines: maxLines,
          minLines: minLines,
          maxLength: maxLength,
          style: TextStyle(fontSize: 12.sp, color: context.color.text.primary),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(fontSize: 12.sp, color: context.color.text.tertiary),
            filled: true,
            fillColor: context.color.bgPanelSoft,
            counterStyle: TextStyle(fontSize: 10.sp, color: context.color.text.tertiary),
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
          ),
        ),
      ],
    ));
  }
}
