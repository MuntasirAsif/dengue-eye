import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routes/route_const.dart';
import '../../../../../core/service/websocket/reports_web_socket_service.dart';
import '../../../../../core/static/theme/theme.dart';
import '../../../report/presentation/utils/report_error_messages.dart';
import '../../../../widgets/animations/screen_animations.dart';
import '../../../../widgets/dengue/dengue_badge.dart';
import '../../../../widgets/dengue/dengue_button.dart';
import '../../../../widgets/dengue/dengue_card.dart';
import '../../../../widgets/dengue/timeline_widget.dart';
import '../../../reports/domain/provider/report_repository_provider.dart';

part 'part/processing_widgets.dart';

String _shortId(String id) {
  if (id.length <= 8) return id;
  return '${id.substring(0, 8)}…';
}

class ProcessingScreen extends ConsumerStatefulWidget {
  const ProcessingScreen({super.key, this.reportId});

  final String? reportId;

  @override
  ConsumerState<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends ConsumerState<ProcessingScreen> {
  StreamSubscription<ReportWsEvent>? _wsSub;
  Timer? _poll;
  TimelineState _queued = TimelineState.done;
  TimelineState _evidence = TimelineState.active;
  TimelineState _ward = TimelineState.pending;
  TimelineState _analysis = TimelineState.pending;
  TimelineState _report = TimelineState.pending;
  TimelineState _complete = TimelineState.pending;
  String? _lastError;
  String? _rejectionCode;

  @override
  void initState() {
    super.initState();
    final ws = ref.read(reportsWebSocketServiceProvider);
    ws.connect();
    _wsSub = ws.events.listen(_onEvent);
    if (widget.reportId != null) {
      _poll = Timer.periodic(const Duration(seconds: 3), (_) => _pollStatus());
    }
  }

  @override
  void dispose() {
    _wsSub?.cancel();
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _pollStatus() async {
    if (widget.reportId == null) return;
    final repo = ref.read(reportRepositoryProvider);
    try {
      final status = await repo.fetchStatus(widget.reportId!);
      if (!mounted || status == null) return;
      if (status.status == 'completed') {
        if (mounted) context.go('${RouteConst.analysis}?id=${widget.reportId}');
      } else if (status.status == 'rejected' || status.status == 'failed') {
        setState(() {
          _rejectionCode = status.rejectionReason ?? status.processingError;
          _lastError = ReportErrorMessages.forRejectionReason(_rejectionCode);
        });
      }
    } catch (_) {}
  }

  void _onEvent(ReportWsEvent event) {
    if (widget.reportId != null && event.reportId != null && event.reportId != widget.reportId) return;
    setState(() {
      switch (event.type) {
        case 'report_queued':
          _queued = TimelineState.done; _evidence = TimelineState.active;
          _ward = TimelineState.pending; _analysis = TimelineState.pending;
          _report = TimelineState.pending; _complete = TimelineState.pending;
        case 'report_validating':
          _evidence = TimelineState.done; _ward = TimelineState.active;
        case 'report_processing':
        case 'report_analyzing':
          _ward = TimelineState.done; _analysis = TimelineState.active;
        case 'report_completed':
          _evidence = TimelineState.done; _ward = TimelineState.done;
          _analysis = TimelineState.done; _report = TimelineState.done;
          _complete = TimelineState.done;
          _poll?.cancel();
          if (widget.reportId != null && mounted) {
            context.go('${RouteConst.analysis}?id=${widget.reportId}');
          }
        case 'report_rejected':
        case 'report_failed':
          _rejectionCode = event.reason ?? event.error ?? event.status;
          _lastError = ReportErrorMessages.forRejectionReason(_rejectionCode);
          _poll?.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final reportId = widget.reportId;
    final failed = _lastError != null;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _ProcessingAppBar(reportId: reportId, failed: failed),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                children: [
                  if (!failed) _WhatToExpectCard(),
                  if (!failed) 12.verticalSpace,
                  AnimatedCard(child: DengueCard(
                    child: StaggeredColumn(
                      stagger: 50,
                      children: [
                        TimelineItem(title: 'Sending your report', subtitle: 'Your photo and location are on the way', state: _queued),
                        TimelineItem(title: 'Checking photo quality', subtitle: 'Making sure the image is clear enough to analyze', state: _evidence),
                        TimelineItem(title: 'Finding your ward', subtitle: 'Matching your GPS to the right ward and area', state: _ward),
                        TimelineItem(title: 'Looking for breeding sites', subtitle: 'AI checks for standing water, drains, and containers', state: _analysis),
                        TimelineItem(title: 'Writing up the findings', subtitle: 'Building a risk score for operations', state: _report),
                        TimelineItem(title: 'Done — opening your results', subtitle: 'You will see the verdict in a moment', state: _complete, isLast: true),
                      ],
                    ),
                  )),
                  14.verticalSpace,
                  if (failed)
                    _FailureCard(message: _lastError!, onRetake: () => context.go(RouteConst.report))
                  else
                    const _StayInfoCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
