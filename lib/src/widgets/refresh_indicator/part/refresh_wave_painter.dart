part of '../my_refresh_indicator.dart';

class _WavePainter extends CustomPainter {
  const _WavePainter({
    required this.value,
    required this.state,
    required this.spinAngle,
    required this.color,
    required this.strokeWidth,
  });

  final double value;
  final IndicatorState state;
  final double spinAngle;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final isLoading = state == IndicatorState.loading;
    final isComplete = state == IndicatorState.complete;

    const n = 7;
    const barW = 4.5;
    const gap = 2.0;
    const totalW = n * barW + (n - 1) * gap;
    final startX = cx - totalW / 2 + barW / 2;
    const maxH = 22.0;

    if (isLoading) {
      for (int i = 0; i < n; i++) {
        final x = startX + i * (barW + gap);
        final phase = spinAngle * 2.2 + i * (pi * 2 / n) * 0.85;
        final t = (sin(phase) + 1) / 2;
        final h = 4.0 + t * maxH;
        final op = 0.35 + 0.65 * t;
        final rr = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, cy), width: barW, height: h),
          const Radius.circular(barW / 2),
        );
        canvas.drawRRect(
          rr,
          Paint()
            ..color = color.withValues(alpha: op)
            ..style = PaintingStyle.fill,
        );
      }
      canvas.drawLine(
        Offset(cx - totalW / 2, cy + maxH / 2 + 4),
        Offset(cx + totalW / 2, cy + maxH / 2 + 4),
        Paint()
          ..color = color.withValues(alpha: 0.12)
          ..strokeWidth = 1.0,
      );
    } else if (isComplete) {
      const heights = [4.0, 10.0, 18.0, 10.0, 4.0];
      const cn = 5;
      const cBarW = 4.0;
      const cGap = 3.0;
      const cTotalW = cn * cBarW + (cn - 1) * cGap;
      final cStartX = cx - cTotalW / 2 + cBarW / 2;
      for (int i = 0; i < cn; i++) {
        final x = cStartX + i * (cBarW + cGap);
        final h = heights[i];
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(x, cy), width: cBarW, height: h),
            const Radius.circular(cBarW / 2),
          ),
          Paint()
            ..color = color.withValues(alpha: 0.25)
            ..style = PaintingStyle.fill,
        );
      }
      canvas.drawCircle(
        Offset(cx, cy),
        size.width * 0.38,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth * 0.9,
      );
      final ir = size.width * 0.16;
      canvas.drawPath(
        Path()
          ..moveTo(cx - ir, cy)
          ..lineTo(cx - ir * 0.1, cy + ir * 0.8)
          ..lineTo(cx + ir, cy - ir * 0.5),
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    } else {
      final p = value.clamp(0.0, 1.0);
      const dn = 5;
      const dBarW = 4.0;
      const dGap = 3.0;
      const dTotalW = dn * dBarW + (dn - 1) * dGap;
      final dStartX = cx - dTotalW / 2 + dBarW / 2;
      for (int i = 0; i < dn; i++) {
        final x = dStartX + i * (dBarW + dGap);
        final wave = sin((i / (dn - 1)) * pi);
        final h = (4.0 + p * 18.0 * (0.35 + 0.65 * wave)).clamp(2.0, 22.0);
        final op = 0.25 + 0.65 * p * (0.4 + 0.6 * wave);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(x, cy), width: dBarW, height: h),
            const Radius.circular(dBarW / 2),
          ),
          Paint()
            ..color = color.withValues(alpha: op)
            ..style = PaintingStyle.fill,
        );
      }
      if (p > 0.1) {
        canvas.drawPath(
          Path()
            ..moveTo(cx, cy + 16)
            ..lineTo(cx - 5, cy + 11)
            ..moveTo(cx, cy + 16)
            ..lineTo(cx + 5, cy + 11),
          Paint()
            ..color = color.withValues(alpha: p)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8
            ..strokeCap = StrokeCap.round,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) =>
      old.value != value ||
      old.state != state ||
      old.spinAngle != spinAngle ||
      old.color != color;
}
