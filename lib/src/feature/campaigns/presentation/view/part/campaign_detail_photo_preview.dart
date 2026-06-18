part of '../campaign_detail_screen.dart';

void _showPhotoPreview(BuildContext context, CampaignPhoto photo) {
  final url = MediaUrlResolver.resolve(
    photo.imageUrl ?? photo.optimizedUrl ?? photo.thumbnailUrl,
  );
  showDialog<void>(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: context.color.bgShell,
      child: SizedBox(
        width: 360.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (url != null)
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
                child: CachedNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => Container(
                    height: 200.h,
                    color: context.color.bgPanelSoft,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image),
                  ),
                ),
              ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (photo.photoType != null)
                    DengueBadge(label: photo.photoType!, type: BadgeType.info),
                  if (photo.caption != null) ...[
                    8.verticalSpace,
                    Text(
                      photo.caption!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: context.color.text.primary,
                        height: 1.4,
                      ),
                    ),
                  ],
                  if (photo.takenAt != null) ...[
                    6.verticalSpace,
                    Text(
                      'Taken ${photo.takenAt!}',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.color.text.tertiary,
                      ),
                    ),
                  ],
                  if (photo.uploadedByName != null) ...[
                    4.verticalSpace,
                    Text(
                      'by ${photo.uploadedByName!}',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.color.text.tertiary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
