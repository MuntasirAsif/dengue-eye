part of '../map_screen.dart';

String _timeAgo(String? raw) {
  if (raw == null) return '';
  try {
    final dt = DateTime.parse(raw).toLocal();
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${dt.day}/${dt.month}';
  } catch (_) {
    return raw;
  }
}

Color _ciColor(double? score) {
  if (score == null) return const Color(0xFF94A3B8);
  if (score >= 0.8) return const Color(0xFFE11D48);
  if (score >= 0.6) return const Color(0xFFF97316);
  if (score >= 0.4) return const Color(0xFFEAB308);
  return const Color(0xFF22C55E);
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 7.h),
        decoration: BoxDecoration(
          color: context.color.bgPanelSoft,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: context.color.borderSoft),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 13.r, color: context.color.primary),
            5.horizontalSpace,
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: context.color.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
