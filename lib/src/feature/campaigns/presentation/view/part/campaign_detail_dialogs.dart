part of '../campaign_detail_screen.dart';

Future<String?> _showJoinMessageDialogLocal(BuildContext context) async {
  final controller = TextEditingController();
  final result = await showDialog<String?>(
    context: context,
    builder: (ctx) {
      return AlertDialog(
        backgroundColor: context.color.bgShell,
        title: Text(
          'Send a message to the campaign owner',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: context.color.text.primary,
          ),
        ),
        content: TextField(
          controller: controller,
          maxLines: 4,
          maxLength: 280,
          autofocus: true,
          style: TextStyle(fontSize: 12.sp, color: context.color.text.primary),
          decoration: InputDecoration(
            hintText: 'Why do you want to join? (skills, time, area, etc.)',
            filled: true,
            fillColor: context.color.bgPanelSoft,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: context.color.borderSoft),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, null),
            child: Text(
              'Cancel',
              style: TextStyle(color: context.color.text.secondary),
            ),
          ),
          FilledButton(
            onPressed: () {
              final txt = controller.text.trim();
              Navigator.pop(ctx, txt.isEmpty ? 'Joining from mobile app' : txt);
            },
            child: const Text('Send request'),
          ),
        ],
      );
    },
  );
  controller.dispose();
  return result;
}
