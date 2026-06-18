import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/network/media_url_resolver.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../../reports/data/model/report_models.dart';
import '../../../reports/data/repository/report_repository.dart';
import '../../../reports/domain/provider/report_repository_provider.dart';

part 'part/my_reports_state.dart';
part 'part/my_reports_header.dart';
part 'part/my_reports_list.dart';
part 'part/my_reports_filter_chips.dart';

class MyReportsScreen extends ConsumerWidget {
  const MyReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(_myReportsProvider);
    final notifier = ref.read(_myReportsProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _header(context, state.items.length, notifier.refresh),
            _filters(context, ref, notifier, state),
            Expanded(
              child: state.error != null && state.items.isEmpty
                  ? _ErrorView(
                      message: state.error!,
                      onRetry: notifier.refresh,
                    )
                  : state.items.isEmpty && state.loading
                      ? const _ShimmerList()
                      : state.items.isEmpty
                          ? const _Empty()
                          : RefreshIndicator(
                              onRefresh: notifier.refresh,
                              child: ListView.separated(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 14.w, vertical: 12.h),
                                itemCount:
                                    state.items.length + (state.hasMore ? 1 : 0),
                                separatorBuilder: (_, _) => 8.verticalSpace,
                                itemBuilder: (_, i) {
                                  if (i >= state.items.length) {
                                    notifier.loadMore();
                                    return const _LoadMoreSentinel();
                                  }
                                  return _ReportRow(item: state.items[i]);
                                },
                              ),
                            ),
            ),
          ],
        ),
      ),
    );
  }
}
