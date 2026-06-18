import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/network/backend_error.dart';
import '../../../../../core/service/network/media_url_resolver.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/dengue/action_tag.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_button.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../../../widgets/dengue/metric_box.dart';
import '../../../../widgets/dengue/section_label.dart';
import '../../../../widgets/animations/screen_animations.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../campaigns/domain/provider/campaigns_repository_provider.dart';
import '../../data/model/intelligence_models.dart';
import '../../domain/provider/intelligence_repository_provider.dart';

part 'part/intel_loading.dart';
part 'part/intel_audio.dart';
part 'part/intel_header.dart';
part 'part/intel_providers.dart';
part 'part/intel_analysis_card.dart';
part 'part/intel_alerts.dart';
part 'part/intel_news_suggestions.dart';

class IntelligenceScreen extends ConsumerStatefulWidget {
  const IntelligenceScreen({super.key});

  @override
  ConsumerState<IntelligenceScreen> createState() =>
      _IntelligenceScreenState();
}

class _IntelligenceScreenState extends ConsumerState<IntelligenceScreen> {
  @override
  Widget build(BuildContext context) {
    final latestAsync = ref.watch(_analysisLatestProvider);
    final newsAsync = ref.watch(_newsProvider);
    final campaignsAsync = ref.watch(_aiSuggestedCampaignsProvider);
    final communityAsync = ref.watch(_communityCampaignsProvider);
    final alertsAsync = ref.watch(_alertsProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AnimatedSectionX(
              child: _IntelHeader(latestAsync: latestAsync),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(_analysisLatestProvider);
                  ref.invalidate(_newsProvider);
                  ref.invalidate(_aiSuggestedCampaignsProvider);
                  ref.invalidate(_communityCampaignsProvider);
                  ref.invalidate(_alertsProvider);
                },
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                  children: [
                    StaggeredColumn(
                      children: [
                        latestAsync.when(
                          data: (item) => _AnalysisCard(item: item),
                          loading: () => const _LoadingCard(),
                          error: (e, _) => _ErrorCard(
                            message: BackendError.fromException(e).message,
                          ),
                        ),
                        const SectionLabel('alerts'),
                        alertsAsync.when(
                          data: (items) {
                            if (items.isEmpty) {
                              return const _EmptyCard(
                                message: 'No active alerts right now.',
                              );
                            }
                            return Column(
                              children: [
                                for (final a in items)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 10.h),
                                    child: _AlertCard(item: a),
                                  ),
                              ],
                            );
                          },
                          loading: () => const _LoadingCard(),
                          error: (e, _) => _ErrorCard(
                            message: BackendError.fromException(e).message,
                          ),
                        ),
                        const SectionLabel('AI news feed'),
                        newsAsync.when(
                          data: (items) {
                            if (items.isEmpty) {
                              return const _EmptyCard(
                                message: 'No news items yet.',
                              );
                            }
                            return Column(
                              children: [
                                for (final n in items)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 10.h),
                                    child: _NewsCard(item: n),
                                  ),
                              ],
                            );
                          },
                          loading: () => const _LoadingCard(),
                          error: (e, _) => _ErrorCard(
                            message: BackendError.fromException(e).message,
                          ),
                        ),
                        const SectionLabel('community campaigns nearby'),
                        communityAsync.when(
                          data: (items) {
                            if (items.isEmpty) {
                              return const _EmptyCard(
                                message: 'No nearby community campaigns yet.',
                              );
                            }
                            return Column(
                              children: [
                                for (final s in items)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 10.h),
                                    child: _SuggestionCard(
                                      item: s,
                                      showCreateCta: false,
                                    ),
                                  ),
                              ],
                            );
                          },
                          loading: () => const _LoadingCard(),
                          error: (e, _) => _ErrorCard(
                            message: BackendError.fromException(e).message,
                          ),
                        ),
                        const SectionLabel('AI campaign suggestions'),
                        campaignsAsync.when(
                          data: (items) {
                            if (items.isEmpty) {
                              return const _EmptyCard(
                                message: 'No AI campaign suggestions yet.',
                              );
                            }
                            return Column(
                              children: [
                                for (final s in items)
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 10.h),
                                    child: _SuggestionCard(item: s),
                                  ),
                              ],
                            );
                          },
                          loading: () => const _LoadingCard(),
                          error: (e, _) => _ErrorCard(
                            message: BackendError.fromException(e).message,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
