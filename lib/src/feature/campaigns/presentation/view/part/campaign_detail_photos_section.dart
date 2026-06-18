part of '../campaign_detail_screen.dart';

class _PhotosSection extends ConsumerWidget {
  const _PhotosSection({
    required this.photos,
    required this.campaignId,
  });

  final List<CampaignPhoto> photos;
  final String campaignId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedSectionX(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionLabel('photos'),
              MiniButton(
                label: 'Add evidence photo',
                icon: Icons.add_a_photo_outlined,
                onPressed: () =>
                    _showAddPhotoSheet(context, ref, campaignId),
              ),
            ],
          ),
        ),
        8.verticalSpace,
        if (photos.isEmpty)
          DengueCard(
            child: Row(
              children: [
                Icon(
                  Icons.photo_library_outlined,
                  color: context.color.text.tertiary,
                  size: 16.r,
                ),
                8.horizontalSpace,
                Expanded(
                  child: Text(
                    'No photos yet.',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.color.text.secondary,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          SizedBox(
            height: 90.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: photos.length,
              separatorBuilder: (_, _) => 8.horizontalSpace,
              itemBuilder: (_, i) {
                final photo = photos[i];
                final url = MediaUrlResolver.resolve(
                  photo.thumbnailUrl ??
                      photo.optimizedUrl ??
                      photo.imageUrl,
                );
                return GestureDetector(
                  onTap: () => _showPhotoPreview(context, photo),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: SizedBox(
                      width: 130.w,
                      height: 90.h,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: url != null
                                ? CachedNetworkImage(
                                    imageUrl: url,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, _, _) =>
                                        Container(
                                          color: context
                                              .color
                                              .bgPanelSoft,
                                          alignment: Alignment.center,
                                          child: Icon(
                                            Icons.broken_image,
                                            color: context
                                                .color
                                                .text
                                                .tertiary,
                                          ),
                                        ),
                                  )
                                : Container(
                                    color: context.color.bgPanelSoft,
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.image,
                                      color:
                                          context.color.text.tertiary,
                                    ),
                                  ),
                          ),
                          if (photo.photoType != null)
                            Positioned(
                              top: 4.h,
                              left: 4.w,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 5.w,
                                  vertical: 2.h,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(
                                    alpha: 0.55,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    4.r,
                                  ),
                                ),
                                child: Text(
                                  photo.photoType!,
                                  style: TextStyle(
                                    fontSize: 8.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
