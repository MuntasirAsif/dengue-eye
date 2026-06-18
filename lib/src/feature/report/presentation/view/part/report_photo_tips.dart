part of '../report_screen.dart';

class _TipChip extends StatelessWidget {
  const _TipChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: context.color.bgPanelSoft,
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(color: context.color.borderSoft),
      ),
      child: Text(label, style: TextStyle(fontSize: 10.sp, color: context.color.text.secondary)),
    );
  }
}

class _PhotoTips extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSection(child: DengueSoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.tips_and_updates_outlined, size: 14.r, color: context.color.statusAmber),
              6.horizontalSpace,
              Text(
                'What makes a good report photo',
                style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w700, color: context.color.text.primary),
              ),
            ],
          ),
          8.verticalSpace,
          _TipRow(icon: Icons.wb_sunny_outlined, text: 'Take it in daylight when possible'),
          _TipRow(icon: Icons.center_focus_strong_outlined, text: 'Get close and hold the phone steady'),
          _TipRow(icon: Icons.water_drop_outlined, text: 'Make sure the water is clearly visible'),
          _TipRow(icon: Icons.no_photography_outlined, text: 'Skip blurry or far-away shots'),
        ],
      ),
    ));
  }
}

class _TipRow extends StatelessWidget {
  const _TipRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 6.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 12.r, color: context.color.text.tertiary),
          8.horizontalSpace,
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 11.sp, color: context.color.text.secondary, height: 1.4)),
          ),
        ],
      ),
    );
  }
}
