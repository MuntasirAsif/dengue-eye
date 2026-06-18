part of '../report_screen.dart';

Future<void> _showImageSourceSheetImpl(BuildContext context, WidgetRef ref) async {
  final hasImage = ref.read(reportViewModelProvider).image != null;
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.color.bgShell,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  children: [
                    Text(
                      'Add a photo',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: context.color.text.primary,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.camera_alt, color: context.color.primary),
                title: const Text('Take a photo with the camera'),
                subtitle: const Text('Best for live reports from the field'),
                onTap: () {
                  Navigator.pop(ctx);
                  ref.read(reportViewModelProvider.notifier).pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library, color: context.color.primary),
                title: const Text('Choose from gallery'),
                subtitle: const Text('Use a photo you took earlier'),
                onTap: () {
                  Navigator.pop(ctx);
                  ref.read(reportViewModelProvider.notifier).pickImage(ImageSource.gallery);
                },
              ),
              if (hasImage)
                ListTile(
                  leading: Icon(Icons.delete_outline, color: context.color.statusRed),
                  title: const Text('Remove photo'),
                  onTap: () {
                    Navigator.pop(ctx);
                    ref.read(reportViewModelProvider.notifier).clearImage();
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}

Future<bool?> _confirmResetImpl(BuildContext context, WidgetRef ref) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: context.color.bgShell,
      title: Text(
        'Clear photo and location?',
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          color: context.color.text.primary,
        ),
      ),
      content: Text(
        'This will remove the captured photo and the locked GPS fix. '
        'Your note, name, and phone number will be kept so you can re-capture without re-typing them.',
        style: TextStyle(
          fontSize: 12.sp,
          color: context.color.text.secondary,
          height: 1.4,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text('Cancel', style: TextStyle(color: context.color.text.secondary)),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: context.color.statusRed),
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Clear'),
        ),
      ],
    ),
  );
}
