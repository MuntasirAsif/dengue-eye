part of '../report_screen.dart';

class _ReadySummary extends StatelessWidget {
  const _ReadySummary({required this.imageOk, required this.gpsOk, required this.hasNote});
  final bool imageOk;
  final bool gpsOk;
  final bool hasNote;

  @override
  Widget build(BuildContext context) {
    return AnimatedCard(child: DengueSoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle_outline, color: context.color.primary, size: 14.r),
              6.horizontalSpace,
              Text(
                'Ready to send',
                style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: context.color.text.primary),
              ),
            ],
          ),
          6.verticalSpace,
          _SummaryRow(icon: Icons.photo_camera_outlined, label: 'Photo', value: imageOk ? 'Added' : 'Missing', ok: imageOk),
          _SummaryRow(icon: Icons.location_on_outlined, label: 'Location', value: gpsOk ? 'Locked' : 'Missing', ok: gpsOk),
          _SummaryRow(icon: Icons.edit_note_outlined, label: 'Note', value: hasNote ? 'Added' : 'No note', ok: hasNote),
        ],
      ),
    ));
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.icon, required this.label, required this.value, required this.ok});
  final IconData icon;
  final String label;
  final String value;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Row(
        children: [
          Icon(icon, size: 12.r, color: ok ? context.color.primary : context.color.text.tertiary),
          8.horizontalSpace,
          Text(label, style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary)),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: ok ? context.color.primary : context.color.text.tertiary,
            ),
          ),
        ],
      ),
    );
  }
}
