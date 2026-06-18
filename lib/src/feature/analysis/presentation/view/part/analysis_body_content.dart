part of '../analysis_screen.dart';

extension _AnalysisBodyContent on _AnalysisBody {
  Widget _buildHeader(BuildContext context, BadgeType riskType) {
    return AnimatedSectionX(
      child: Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
      decoration: BoxDecoration(
        color: context.color.scaffoldBackground.withValues(alpha: 0.96),
        border: Border(bottom: BorderSide(color: context.color.borderSoft)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: Icon(Icons.arrow_back, color: context.color.text.primary),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Report reviewed',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: context.color.text.primary,
                  ),
                ),
                Text(
                  detail.displayLocation ??
                      detail.wardName ??
                      detail.wardNo ??
                      'Analysis complete',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: context.color.text.secondary,
                  ),
                ),
                if (detail.id != null && kDebugMode)
                  Text(
                    'id: ${detail.id}',
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontFamily: 'JetBrains Mono',
                      color: context.color.text.tertiary,
                    ),
                  ),
              ],
            ),
          ),
          DengueBadge(
            label: _riskLabel(detail.riskTier),
            type: riskType,
          ),
        ],
      ),
    ),
    );
  }

  Widget _buildConfidenceSection(
      BuildContext context, int confidencePct, int ciScore) {
    return AnimatedSection(
      child: Column(
        children: [
          const SectionLabel('How confident is the AI?'),
          AnimatedCard(
            child: DengueCard(
              child: Row(
                children: [
                  Expanded(
                    child: _ExplainedMetric(
                      value: confidencePct > 0 ? '$confidencePct%' : '–',
                      label: 'AI confidence',
                      helper:
                          'How sure the AI is about this finding. Higher means a clearer match.',
                      valueColor: context.color.text.primary,
                    ),
                  ),
                  10.horizontalSpace,
                  Expanded(
                    child: _ExplainedMetric(
                      value: ciScore > 0 ? '$ciScore' : '–',
                      label: 'Breeding-site score',
                      helper:
                          'How strongly the photo looks like a breeding site (0–100).',
                      valueColor: context.color.text.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRiskSection(BuildContext context, double cbrs) {
    return AnimatedSection(
      child: Column(
        children: [
          10.verticalSpace,
          const SectionLabel('How risky is this area?'),
          AnimatedCard(
            child: DengueCard(
              child: Row(
                children: [
                  Expanded(
                    child: _ExplainedMetric(
                      value: cbrs > 0 ? cbrs.toStringAsFixed(1) : '–',
                      label: 'Outbreak risk',
                      helper:
                          'Combined risk for the whole ward, including nearby reports.',
                      valueColor: context.color.text.primary,
                    ),
                  ),
                  10.horizontalSpace,
                  Expanded(
                    child: _ExplainedMetric(
                      value: detail.siteType ?? '–',
                      label: 'Site type',
                      helper:
                          'What the AI thinks it saw: drain, container, standing water, etc.',
                      valueColor: context.color.high,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAiEvidenceSection(BuildContext context) {
    return AnimatedSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('What the AI saw'),
          AnimatedCard(
            child: DengueCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    detail.visualEvidence.isNotEmpty
                        ? detail.visualEvidence.first
                        : (detail.recommendedAction ??
                            'Evidence captured by analysis.'),
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: context.color.text.primary,
                      height: 1.25,
                    ),
                  ),
                  if (detail.annotation != null &&
                      detail.annotation!.isNotEmpty) ...[
                    6.verticalSpace,
                    Text(
                      'Your note: ${detail.annotation!}',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: context.color.text.secondary,
                        height: 1.45,
                      ),
                    ),
                  ],
                  8.verticalSpace,
                  TagRow(_buildTags(detail)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
