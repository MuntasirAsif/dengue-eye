part of '../analysis_screen.dart';

class _AnalysisData {
  final ReportDetailModel? detail;
  final NearbyReportSummary? nearby;
  const _AnalysisData({this.detail, this.nearby});
}

class _VerdictCopy {
  final String headline;
  final String summary;
  const _VerdictCopy({required this.headline, required this.summary});
}

_VerdictCopy _verdictFor(ReportDetailModel d) {
  final tier = (d.riskTier ?? '').toLowerCase();
  if (tier == 'critical') {
    return const _VerdictCopy(
      headline: 'High-risk dengue site',
      summary:
          'The AI sees strong signs of a dengue breeding site. Operations should treat this as a priority.',
    );
  }
  if (tier == 'high') {
    return const _VerdictCopy(
      headline: 'Likely breeding site',
      summary:
          'There is a good chance this is a dengue breeding site. A cleanup visit is recommended soon.',
    );
  }
  if (tier == 'moderate' || tier == 'watch') {
    return const _VerdictCopy(
      headline: 'Worth a closer look',
      summary:
          'There may be early signs of a breeding site here. Operations can include this in their next sweep.',
    );
  }
  if (tier == 'low') {
    return const _VerdictCopy(
      headline: 'Looks low risk',
      summary:
          'We did not find strong signs of a breeding site. Operations will keep an eye on this area.',
    );
  }
  return const _VerdictCopy(
    headline: 'Report reviewed',
    summary:
        'Your report was analyzed and added to the ward picture. Thank you for reporting.',
  );
}
