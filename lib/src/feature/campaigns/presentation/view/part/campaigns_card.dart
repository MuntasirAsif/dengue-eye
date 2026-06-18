part of '../campaigns_screen.dart';

class _CampaignCard extends ConsumerWidget {
  const _CampaignCard({required this.campaign, this.isPending = false});

  final CampaignModel campaign;
  final bool isPending;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final risk = (campaign.wardNo ?? '').toLowerCase();
    final badgeType = switch (risk) {
      'critical' => BadgeType.critical,
      'high' => BadgeType.high,
      'moderate' => BadgeType.watch,
      _ => BadgeType.info,
    };
    final bannerUrl = MediaUrlResolver.resolve(campaign.bannerUrl);
    return AnimatedCard(
      child: DengueCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (bannerUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: SizedBox(
                  height: 80.h,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: bannerUrl,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) => Container(
                      color: context.color.bgPanelSoft,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.campaign,
                        color: context.color.text.tertiary,
                      ),
                    ),
                  ),
                ),
              ),
            if (bannerUrl != null) 8.verticalSpace,
            AnimatedSectionX(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          campaign.title ?? 'Campaign',
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: context.color.text.primary,
                            height: 1.25,
                          ),
                        ),
                        4.verticalSpace,
                        Text(
                          campaign.displayLocation ??
                              campaign.wardName ??
                              campaign.wardNo ??
                              'Location pending',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: context.color.text.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  DengueBadge(label: campaign.status, type: badgeType),
                ],
              ),
            ),
          if (campaign.description != null) ...[
            8.verticalSpace,
            Text(
              campaign.description!,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                color: context.color.text.secondary,
                height: 1.45,
              ),
            ),
          ],
          if (campaign.suggestedActions.isNotEmpty) ...[
            8.verticalSpace,
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                for (final a in campaign.suggestedActions)
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      color: context.color.bgPanelSoft,
                      borderRadius: BorderRadius.circular(5.r),
                      border: Border.all(color: context.color.borderSoft),
                    ),
                    child: Text(
                      a,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.color.text.secondary,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          10.verticalSpace,
          Row(
            children: [
              Expanded(
                child: SecondaryButton(
                  label: 'Details',
                  icon: Icons.info_outline,
                  onPressed: () => context.push(
                    '${RouteConst.campaignDetail}?id=${campaign.id}',
                  ),
                ),
              ),
              8.horizontalSpace,
              Expanded(
                child: isPending
                    ? const SecondaryButton(
                        label: 'Pending',
                        icon: Icons.hourglass_top,
                      )
                    : PrimaryButton(
                        label: campaign.viewerMembershipStatus == 'joined'
                            ? 'Joined'
                            : 'Join',
                        icon: campaign.viewerMembershipStatus == 'joined'
                            ? Icons.check
                            : Icons.group_add,
                        onPressed:
                            campaign.viewerMembershipStatus == 'joined'
                                ? null
                                : () async {
                                    final message = await _showJoinMessageDialog(
                                      context,
                                    );
                                    if (message == null) return;
                                    if (!context.mounted) return;
                                    final repo = ref.read(
                                      campaignsRepositoryProvider,
                                    );
                                    final ok = await repo.requestJoin(
                                      campaign.id,
                                      message,
                                    );
                                    if (!context.mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          ok
                                              ? 'Join request sent'
                                              : 'Could not request to join',
                                        ),
                                      ),
                                    );
                                    ref.invalidate(myCampaignsBundleProvider);
                                  },
                      ),
              ),
            ],
          ),
        ],
      ),
    ));
  }
}
