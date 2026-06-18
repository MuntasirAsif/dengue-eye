import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/static/theme/theme.dart';
import '../../../../widgets/dengue/activity_item.dart' as dengue_widgets;
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../data/model/me_models.dart';
import '../../data/repository/me_repository.dart';
import '../../domain/provider/me_repository_provider.dart';

part 'part/activity_state.dart';
part 'part/activity_widgets.dart';

class ActivityScreen extends ConsumerWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(_activityPageProvider);
    final notifier = ref.read(_activityPageProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _header(context, state.items.length, notifier.refresh),
            Expanded(
              child: state.error != null && state.items.isEmpty
                  ? _ErrorView(message: state.error!, onRetry: notifier.refresh)
                  : state.items.isEmpty && state.loading
                  ? const _ShimmerActivity()
                  : state.items.isEmpty
                  ? const _EmptyActivity()
                  : RefreshIndicator(
                      onRefresh: notifier.refresh,
                      child: ListView.builder(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 12.h,
                        ),
                        itemCount: state.items.length + (state.hasMore ? 1 : 0),
                        itemBuilder: (_, i) {
                          if (i >= state.items.length) {
                            notifier.loadMore();
                            return const _LoadMoreSentinel();
                          }
                          return _ActivityItemRow(item: state.items[i]);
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
