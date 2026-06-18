part of '../campaign_detail_screen.dart';

Future<void> _showAddPhotoSheet(
  BuildContext context,
  WidgetRef ref,
  String campaignId,
) async {
  final picker = ImagePicker();
  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    backgroundColor: context.color.bgShell,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.camera_alt, color: context.color.primary),
            title: const Text('Take photo'),
            onTap: () => Navigator.pop(ctx, ImageSource.camera),
          ),
          ListTile(
            leading: Icon(Icons.photo_library, color: context.color.primary),
            title: const Text('Choose from gallery'),
            onTap: () => Navigator.pop(ctx, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );
  if (source == null) return;
  final picked = await picker.pickImage(
    source: source,
    imageQuality: 80,
    maxWidth: 1600,
  );
  if (picked == null) return;
  if (!context.mounted) return;
  await _showPhotoMetaDialog(context, ref, campaignId, File(picked.path));
}

Future<void> _showPhotoMetaDialog(
  BuildContext context,
  WidgetRef ref,
  String campaignId,
  File imageFile,
) async {
  String photoType = 'before';
  final caption = TextEditingController();
  final takenAt = TextEditingController(
    text: DateTime.now().toUtc().toIso8601String().substring(0, 10),
  );
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSt) => AlertDialog(
        backgroundColor: context.color.bgShell,
        title: Text(
          'Photo details',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: context.color.text.primary,
          ),
        ),
        content: SizedBox(
          width: 320.w,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.file(
                  imageFile,
                  height: 120.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              10.verticalSpace,
              Text(
                'Photo type',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: context.color.text.tertiary,
                ),
              ),
              4.verticalSpace,
              Wrap(
                spacing: 6.w,
                children: [
                  for (final t in const [
                    'before',
                    'progress',
                    'after',
                    'other',
                  ])
                    ChoiceChip(
                      label: Text(t),
                      selected: photoType == t,
                      onSelected: (_) => setSt(() => photoType = t),
                    ),
                ],
              ),
              10.verticalSpace,
              TextField(
                controller: caption,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Caption (optional)',
                  filled: true,
                  fillColor: context.color.bgPanelSoft,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
              10.verticalSpace,
              TextField(
                controller: takenAt,
                decoration: InputDecoration(
                  labelText: 'Taken at (YYYY-MM-DD)',
                  filled: true,
                  fillColor: context.color.bgPanelSoft,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final repo = ref.read(campaignsRepositoryProvider);
              final uploaded = await repo.uploadPhoto(
                campaignId: campaignId,
                imageFile: imageFile,
                photoType: photoType,
                caption: caption.text.trim().isEmpty
                    ? null
                    : caption.text.trim(),
                takenAt: takenAt.text.trim().isEmpty
                    ? null
                    : takenAt.text.trim(),
              );
              if (ctx.mounted) Navigator.pop(ctx, uploaded != null);
            },
            child: const Text('Upload'),
          ),
        ],
      ),
    ),
  );
  caption.dispose();
  takenAt.dispose();
  if (result == true) {
    ref.invalidate(_campaignPhotosProvider(campaignId));
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Photo uploaded')));
    }
  }
}
