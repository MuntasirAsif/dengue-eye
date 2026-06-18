part of '../analysis_screen.dart';

class _AnalysisBody extends StatelessWidget {
  const _AnalysisBody({
    required this.detail,
    required this.nearby,
    required this.onNotify,
    required this.onShare,
    required this.onOpenOnMap,
    required this.onSendAnother,
    required this.sharing,
    required this.notifying,
  });

  final ReportDetailModel detail;
  final NearbyReportSummary? nearby;
  final VoidCallback onNotify;
  final VoidCallback onShare;
  final VoidCallback onOpenOnMap;
  final VoidCallback onSendAnother;
  final bool sharing;
  final bool notifying;

  @override
  Widget build(BuildContext context) {
    final ciScore = ((detail.visionScore ?? 0) * 100).round();
    final cbrs = detail.cbrsScore ?? 0;
    final confidence = ((detail.confidence ?? 0)).toDouble();
    final confidencePct = (confidence * 100).round();
    final riskType = switch ((detail.riskTier ?? '').toLowerCase()) {
      'critical' => BadgeType.critical,
      'high' => BadgeType.high,
      'moderate' || 'watch' => BadgeType.watch,
      'low' => BadgeType.low,
      _ => BadgeType.info,
    };
    final imageUrl = MediaUrlResolver.resolve(detail.thumbnailUrl) ??
        MediaUrlResolver.resolve(detail.imageUrl);
    final verdict = _verdictFor(detail);

    return Column(
      children: [
        AnimatedSectionX(
          child: _buildHeader(context, riskType),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            children: [
              AnimatedSection(
                child: _VerdictHero(
                  imageUrl: imageUrl,
                  verdict: verdict,
                  riskType: riskType,
                  riskLabel: _riskLabel(detail.riskTier),
                  validationStatus: detail.validationStatus,
                  siteType: detail.siteType,
                ),
              ),
              14.verticalSpace,
              AnimatedSection(delay: 0, child: _buildConfidenceSection(context, confidencePct, ciScore)),
              AnimatedSection(delay: 60, child: _buildRiskSection(context, cbrs)),
              AnimatedSection(delay: 120, child: _buildAiEvidenceSection(context)),
              AnimatedSection(delay: 180, child: _buildActionsSection(context)),
              AnimatedSection(delay: 240, child: _buildNextStepsSection(context)),
              AnimatedSection(delay: 300, child: _buildNearbySection(context)),
              14.verticalSpace,
              AnimatedSection(delay: 360, child: _buildButtonRow1(context)),
              10.verticalSpace,
              AnimatedSection(delay: 420, child: _buildButtonRow2(context)),
            ],
          ),
        ),
      ],
    );
  }

  String _riskLabel(String? tier) {
    return switch ((tier ?? '').toLowerCase()) {
      'critical' => 'critical',
      'high' => 'high',
      'moderate' => 'moderate',
      'watch' => 'watch',
      'low' => 'low',
      _ => 'risk',
    };
  }

  List<String> _buildTags(ReportDetailModel d) {
    final tags = <String>[];
    if (d.waterPresence != null) tags.add(d.waterPresence!.replaceAll('_', ' '));
    if (d.wardNo != null) tags.add(d.wardNo!);
    if (d.areaName != null) tags.add(d.areaName!);
    if (tags.isEmpty) tags.addAll(const ['analysis', 'completed']);
    return tags;
  }
}
