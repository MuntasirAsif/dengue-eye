part of '../campaign_detail_screen.dart';

class _Body extends ConsumerWidget {
  const _Body({
    required this.campaign,
    required this.isRequesting,
    required this.onRequest,
  });

  final CampaignModel campaign;
  final bool isRequesting;
  final VoidCallback onRequest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banner = MediaUrlResolver.resolve(campaign.bannerUrl);
    final tasksAsync = ref.watch(_campaignTasksProvider(campaign.id));
    final photosAsync = ref.watch(_campaignPhotosProvider(campaign.id));
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          AnimatedSectionX(
            child: Stack(
              children: [
                Container(
                  height: 200.h,
                  width: double.infinity,
                  color: const Color(0xFF0D1A14),
                  child: banner != null
                      ? CachedNetworkImage(
                          imageUrl: banner,
                          fit: BoxFit.cover,
                          errorWidget: (_, _, _) => const SizedBox.shrink(),
                        )
                      : Center(
                          child: Icon(
                            Icons.campaign,
                            size: 56.r,
                            color: context.color.primary.withValues(alpha: 0.3),
                          ),
                        ),
                ),
                Positioned(
                  top: 12.h,
                  left: 8.w,
                  child: IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(
                      Icons.arrow_back,
                      color: context.color.text.primary,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: context.color.bgShell.withValues(
                        alpha: 0.7,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSection(
                  delay: 0,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          campaign.title ?? 'Campaign',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: context.color.text.primary,
                            height: 1.2,
                          ),
                        ),
                      ),
                      DengueBadge(
                        label: campaign.status,
                        type: switch ((campaign.status).toLowerCase()) {
                          'active' => BadgeType.low,
                          'completed' => BadgeType.info,
                          'cancelled' => BadgeType.critical,
                          _ => BadgeType.watch,
                        },
                      ),
                    ],
                  ),
                ),
                if (campaign.displayLocation != null)
                  AnimatedSection(
                    delay: 60,
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.h),
                      child: Text(
                        campaign.displayLocation!,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: context.color.text.secondary,
                        ),
                      ),
                    ),
                  ),
                if (campaign.description != null)
                  AnimatedSection(
                    delay: 120,
                    child: Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: Text(
                        campaign.description!,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.color.text.secondary,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ),
                if (campaign.objective != null)
                  AnimatedSection(
                    delay: 180,
                    child: Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: DengueCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Objective',
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: context.color.text.tertiary,
                              ),
                            ),
                            4.verticalSpace,
                            Text(
                              campaign.objective!,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: context.color.text.primary,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                AnimatedSection(
                  delay: 240,
                  child: Padding(
                    padding: EdgeInsets.only(top: 14.h),
                    child: PrimaryButton(
                      label: campaign.viewerMembershipStatus == 'joined'
                          ? 'Joined'
                          : (isRequesting ? 'Requesting…' : 'Request to join'),
                      icon: campaign.viewerMembershipStatus == 'joined'
                          ? Icons.check
                          : Icons.group_add,
                      onPressed:
                          campaign.viewerMembershipStatus == 'joined' ||
                              isRequesting
                          ? null
                          : onRequest,
                    ),
                  ),
                ),
                if (campaign.suggestedActions.isNotEmpty)
                  _SuggestedActions(actions: campaign.suggestedActions),
                tasksAsync.when(
                  data: (tasks) => _TasksSection(
                    tasks: tasks,
                    campaignId: campaign.id,
                  ),
                  loading: () => const _LoadingBlock(),
                  error: (e, _) => Text(
                    'Could not load tasks: ${BackendError.fromException(e).message}',
                    style: TextStyle(
                      color: context.color.statusRed,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
                photosAsync.when(
                  data: (photos) => _PhotosSection(
                    photos: photos,
                    campaignId: campaign.id,
                  ),
                  loading: () => const _LoadingBlock(),
                  error: (e, _) => Text(
                    'Could not load photos: ${BackendError.fromException(e).message}',
                    style: TextStyle(
                      color: context.color.statusRed,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
