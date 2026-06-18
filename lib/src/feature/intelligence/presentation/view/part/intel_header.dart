part of '../intelligence_screen.dart';

class _IntelHeader extends StatelessWidget {
  const _IntelHeader({required this.latestAsync});
  final AsyncValue<AnalysisAudioItem?> latestAsync;

  @override
  Widget build(BuildContext context) {
    return AnimatedSectionX(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
        decoration: BoxDecoration(
          color: context.color.scaffoldBackground.withValues(alpha: 0.96),
          border: Border(bottom: BorderSide(color: context.color.borderSoft)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Intelligence',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: context.color.text.primary,
                    ),
                  ),
                  Text(
                    latestAsync.maybeWhen(
                      data: (item) => item != null ? _intelFormatDate(item.generatedAt) : 'No data yet',
                      orElse: () => 'Loading…',
                    ),
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.color.text.secondary,
                    ),
                  ),
                ],
              ),
            ),
            DengueBadge(
              label: latestAsync.maybeWhen(
                data: (item) => item?.riskLevel ?? '—',
                orElse: () => '…',
              ),
              type: BadgeType.watch,
            ),
          ],
        ),
      ),
    );
  }
}

String _intelFormatDate(String? raw) {
  if (raw == null) return 'No data yet';
  try {
    final dt = DateTime.parse(raw).toLocal();
    return '${dt.day}/${dt.month}/${dt.year} · ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  } catch (_) {
    return raw;
  }
}
