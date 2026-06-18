part of '../my_campaigns_screen.dart';

class _CampaignRow extends StatelessWidget {
  const _CampaignRow({required this.campaign, this.isPending = false});
  final CampaignModel campaign;
  final bool isPending;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('${RouteConst.campaignDetail}?id=${campaign.id}'),
      child: DengueCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    campaign.title ?? 'Campaign',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: context.color.text.primary,
                      height: 1.25,
                    ),
                  ),
                  if (campaign.displayLocation != null)
                    Text(
                      campaign.displayLocation!,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: context.color.text.secondary,
                      ),
                    ),
                ],
              ),
            ),
            DengueBadge(
              label: isPending ? 'pending' : campaign.status,
              type: isPending
                  ? BadgeType.watch
                  : switch (campaign.status.toLowerCase()) {
                      'active' => BadgeType.low,
                      'completed' => BadgeType.info,
                      'cancelled' => BadgeType.critical,
                      'archived' => BadgeType.info,
                      _ => BadgeType.watch,
                    },
            ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.msg});
  final String msg;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_outlined, color: context.color.text.tertiary, size: 36.r),
          10.verticalSpace,
          Text(
            msg,
            style: TextStyle(fontSize: 12.sp, color: context.color.text.secondary),
          ),
        ],
      ),
    );
  }
}
