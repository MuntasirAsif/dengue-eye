import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/network/media_url_resolver.dart';
import '../../../../../core/static/theme/theme.dart';

import '../../../../widgets/dengue/action_tag.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_button.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../../../widgets/dengue/metric_box.dart';
import '../../../../widgets/dengue/section_label.dart';
import '../../../../widgets/animations/screen_animations.dart';
import '../../../reports/data/model/report_models.dart';
import '../../../reports/domain/provider/report_repository_provider.dart';
import '../../../report/presentation/view_model/report_view_model.dart';

part 'part/analysis_data.dart';
part 'part/analysis_body.dart';
part 'part/analysis_body_content.dart';
part 'part/analysis_body_controls.dart';
part 'part/analysis_hero_widget.dart';
part 'part/analysis_mini_widgets.dart';

class AnalysisScreen extends ConsumerStatefulWidget {
  const AnalysisScreen({super.key, this.reportId});

  final String? reportId;

  @override
  ConsumerState<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends ConsumerState<AnalysisScreen> {
  late Future<_AnalysisData> _future;
  bool _sharing = false;
  bool _notifying = false;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_AnalysisData> _load() async {
    final id = widget.reportId;
    if (id == null) {
      return const _AnalysisData(detail: null, nearby: null);
    }
    final repo = ref.read(reportRepositoryProvider);
    final detail = await repo.fetchDetail(id);
    NearbyReportSummary? nearby;
    if (detail != null) {
      try {
        nearby = await repo.fetchNearby(id, radius: 500, limit: 25);
      } catch (_) {}
    }
    return _AnalysisData(detail: detail, nearby: nearby);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<_AnalysisData>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final data = snapshot.data;
            final detail = data?.detail;
            if (detail == null) {
              return AnimatedSection(
                child: _ErrorView(
                  onRetry: () => setState(() => _future = _load()),
                ),
              );
            }
            return AnimatedSection(
              child: _AnalysisBody(
              detail: detail,
              nearby: data?.nearby,
              onNotify: _onNotify,
              onShare: _onShare,
              onOpenOnMap: () => context.go(
                '${RouteConst.map}?reportId=${detail.id ?? ''}',
              ),
              onSendAnother: () {
                ref.read(reportViewModelProvider.notifier).reset();
                context.go(RouteConst.report);
              },
              sharing: _sharing,
              notifying: _notifying,
            ),
              );
          },
        ),
      ),
    );
  }

  Future<void> _onNotify() async {
    final id = widget.reportId;
    if (id == null) return;
    setState(() => _notifying = true);
    try {
      final ok = await ref.read(reportRepositoryProvider).notifyNearby(id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? 'Nearby reporters have been told to check their area.'
                : 'Could not notify nearby reporters. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _notifying = false);
    }
  }

  Future<void> _onShare() async {
    final id = widget.reportId;
    if (id == null) return;
    setState(() => _sharing = true);
    try {
      final ok =
          await ref.read(reportRepositoryProvider).shareToOperationsFeed(id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? 'Shared with the operations team.'
                : 'Could not share with operations. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }
}
