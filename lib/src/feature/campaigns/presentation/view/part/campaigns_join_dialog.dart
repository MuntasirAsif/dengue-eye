part of '../campaigns_screen.dart';

Future<String?> _showJoinMessageDialog(BuildContext context) async {
  return showDialog<String?>(
    context: context,
    builder: (ctx) => const _JoinMessageDialog(),
  );
}

class _JoinMessageDialog extends StatefulWidget {
  const _JoinMessageDialog();
  @override
  State<_JoinMessageDialog> createState() => _JoinMessageDialogState();
}

class _JoinMessageDialogState extends State<_JoinMessageDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
        controller: _controller,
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
          onPressed: () => Navigator.pop(context, null),
          child: Text(
            'Cancel',
            style: TextStyle(color: context.color.text.secondary),
          ),
        ),
        FilledButton(
          onPressed: () {
            final txt = _controller.text.trim();
            Navigator.pop(
              context,
              txt.isEmpty ? 'Joining from mobile app' : txt,
            );
          },
          child: const Text('Send request'),
        ),
      ],
    );
  }
}
