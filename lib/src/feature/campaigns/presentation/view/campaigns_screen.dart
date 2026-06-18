import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:cached_network_image/cached_network_image.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/network/backend_error.dart';
import '../../../../../core/service/network/media_url_resolver.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/animations/screen_animations.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_button.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../../../widgets/dengue/section_label.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../data/model/campaign_models.dart';
import '../../data/repository/campaigns_repository.dart';
import '../../domain/provider/campaigns_repository_provider.dart';

part 'part/campaigns_loading.dart';
part 'part/campaigns_mytab.dart';
part 'part/campaigns_card.dart';
part 'part/campaigns_join_dialog.dart';
part 'part/campaigns_state.dart';
part 'part/campaigns_public_tab.dart';

class CampaignsScreen extends ConsumerStatefulWidget {
  const CampaignsScreen({super.key});

  @override
  ConsumerState<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends ConsumerState<CampaignsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AnimatedSection(
              delay: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
                decoration: BoxDecoration(
                  color: context.color.scaffoldBackground.withValues(alpha: 0.96),
                  border: Border(
                    bottom: BorderSide(color: context.color.borderSoft),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Campaigns',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: context.color.text.primary,
                            ),
                          ),
                          Text(
                            'Recommended and active drives near you',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: context.color.text.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    MiniButton(
                      label: 'Create',
                      icon: Icons.add,
                      onPressed: () => context.push(RouteConst.createCampaign),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSection(
              delay: 80,
              child: Container(
                color: context.color.scaffoldBackground,
                child: TabBar(
                  controller: _tabController,
                  labelColor: context.color.primary,
                  unselectedLabelColor: context.color.text.secondary,
                  indicatorColor: context.color.primary,
                  indicatorWeight: 2,
                  labelStyle: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: const [
                    Tab(text: 'Public'),
                    Tab(text: 'Mine'),
                  ],
                ),
              ),
            ),
            AnimatedSection(
              delay: 160,
              child: Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [_PublicTab(), _MyTab()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
