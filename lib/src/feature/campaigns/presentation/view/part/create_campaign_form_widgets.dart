part of '../create_campaign_screen.dart';

Widget _buildField(
  BuildContext context,
  TextEditingController controller, {
  required String label,
  required String hint,
  int maxLines = 1,
  bool required = false,
  TextInputType? keyboardType,
}) {
  return AnimatedSection(
    child: Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 11.sp, color: context.color.text.tertiary, fontWeight: FontWeight.w600),
          ),
          4.verticalSpace,
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            keyboardType: keyboardType,
            validator: required ? (v) => (v == null || v.trim().isEmpty) ? '$label is required' : null : null,
            style: TextStyle(fontSize: 12.sp, color: context.color.text.primary),
            decoration: InputDecoration(
              hintText: hint,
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
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildDateRow(BuildContext context, String label, DateTime? value, VoidCallback onTap) {
  return AnimatedSection(
    child: DengueCard(
      child: Row(
        children: [
          Expanded(
            child: Text(
              value == null ? label : '$label: ${value.toLocal().toString().split(' ').first}',
              style: TextStyle(fontSize: 12.sp, color: context.color.text.primary),
            ),
          ),
          MiniButton(label: 'Pick', icon: Icons.event, onPressed: onTap),
        ],
      ),
    ),
  );
}

Widget _buildDropdownRow<T>(
  BuildContext context, {
  required String label,
  required T value,
  required List<T> options,
  required ValueChanged<T> onChanged,
}) {
  return AnimatedSection(
    child: DengueCard(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 12.sp, color: context.color.text.primary),
            ),
          ),
          DropdownButton<T>(
            value: value,
            items: options.map((o) => DropdownMenuItem<T>(value: o, child: Text(o.toString()))).toList(),
            onChanged: (v) { if (v != null) onChanged(v); },
            dropdownColor: context.color.bgShell,
            style: TextStyle(color: context.color.text.primary, fontSize: 12.sp),
            underline: const SizedBox.shrink(),
          ),
        ],
      ),
    ),
  );
}
