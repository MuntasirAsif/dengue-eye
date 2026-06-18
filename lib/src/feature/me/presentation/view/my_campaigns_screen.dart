import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/network/backend_error.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../../campaigns/data/model/campaign_models.dart';
import '../../../campaigns/presentation/view/campaigns_screen.dart'
    show myCampaignsBundleProvider;

part 'part/my_campaigns_helpers.dart';

class MyCampaignsScreen extends ConsumerStatefulWidget {
  const MyCampaignsScreen({super.key});

  @override
  ConsumerState<MyCampaignsScreen> createState() => _MyCampaignsScreenState();
}

class _MyCampaignsScreenState extends ConsumerState<MyCampaignsScreen> {
  @override
  Widget build(BuildContext context) {
    final async = ref.watch(myCampaignsBundleProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
              decoration: BoxDecoration(
                color: context.color.scaffoldBackground.withValues(alpha: 0.96),
                border: Border(
                    bottom: BorderSide(color: context.color.borderSoft)),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(Icons.arrow_back,
                        color: context.color.text.primary),
                  ),
                  Expanded(
                    child: Text(
                      'My campaigns',
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: context.color.text.primary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () =>
                        ref.invalidate(myCampaignsBundleProvider),
                    icon: Icon(Icons.refresh,
                        color: context.color.text.primary),
                  ),
                ],
              ),
            ),
            Expanded(
              child: async.when(
                data: (bundle) {
                  if (bundle == null) {
                    return const _Empty(msg: 'No campaigns yet.');
                  }
                  return RefreshIndicator(
                    onRefresh: () async =>
                        ref.invalidate(myCampaignsBundleProvider),
                    child: ListView(
                      padding: EdgeInsets.symmetric(
                          horizontal: 14.w, vertical: 12.h),
                      children: [
                        _section('Created by me', bundle.created,
                            isPending: false),
                        _section('I manage', bundle.managed),
                        _section('Joined', bundle.joined),
                        _section('Pending requests', bundle.pending,
                            isPending: true),
                        _section('Rejected', bundle.rejected,
                            isPending: true),
                        12.verticalSpace,
                      ],
                    ),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Text(
                    'Could not load: ${BackendError.fromException(e).message}',
                    style: TextStyle(color: context.color.statusRed),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<CampaignModel> items,
      {bool isPending = false}) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 6.h, bottom: 6.h),
          child: Text(
            '$title (${items.length})',
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w700,
              color: context.color.text.tertiary,
              letterSpacing: 0.4,
            ),
          ),
        ),
        for (final c in items) ...[
          _CampaignRow(campaign: c, isPending: isPending),
          8.verticalSpace,
        ],
      ],
    );
  }
}


