part of '../my_refresh_indicator.dart';

class _RipplePainter extends CustomPainter {
  const _RipplePainter({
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
    final center = Offset(cx, cy);
    final maxR = size.width / 2;

    final isLoading = state == IndicatorState.loading;
    final isComplete = state == IndicatorState.complete;

    if (isLoading || isComplete) {
      if (!isComplete) {
        for (int i = 0; i < 3; i++) {
          final phase = (spinAngle * 0.8 + i * 2.1) % (2 * pi);
          final t = (sin(phase) + 1) / 2;
          final r = 4.0 + t * (maxR - 6);
          final opacity = 0.55 * (1 - t);
          canvas.drawCircle(
            center,
            r,
            Paint()
              ..color = color.withValues(alpha: opacity)
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth * 0.75,
          );
        }
      }

      final dashPaint = Paint()
        ..color = isComplete ? color : color.withValues(alpha: 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      const dashCount = 8;
      for (int i = 0; i < dashCount; i++) {
        final startAngle = spinAngle + (i / dashCount) * 2 * pi;
        final sweepAngle = (1 / dashCount) * 2 * pi * 0.55;
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: maxR - strokeWidth),
          startAngle,
          sweepAngle,
          false,
          dashPaint,
        );
      }

      canvas.drawCircle(
        center,
        strokeWidth * 1.4,
        Paint()
          ..color = color
          ..style = PaintingStyle.fill,
      );

      if (isComplete) {
        for (int i = 0; i < 8; i++) {
          final angle = (i / 8) * 2 * pi;
          final inner = maxR * 0.45;
          final outer = maxR * 0.75;
          canvas.drawLine(
            Offset(cx + inner * cos(angle), cy + inner * sin(angle)),
            Offset(cx + outer * cos(angle), cy + outer * sin(angle)),
            Paint()
              ..color = color.withValues(alpha: 0.65)
              ..strokeWidth = strokeWidth * 0.75
              ..strokeCap = StrokeCap.round,
          );
        }
        final r = size.width * 0.16;
        canvas.drawPath(
          Path()
            ..moveTo(cx - r, cy)
            ..lineTo(cx - r * 0.1, cy + r * 0.8)
            ..lineTo(cx + r, cy - r * 0.55),
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = strokeWidth
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }
    } else {
      final progress = value.clamp(0.0, 1.0);
      const rings = [0.38, 0.62, 1.0];
      for (int i = 0; i < rings.length; i++) {
        final r = rings[i] * (maxR - strokeWidth) * progress;
        if (r < 1) continue;
        canvas.drawCircle(
          center,
          r,
          Paint()
            ..color = color.withValues(alpha: 0.1 + i * 0.1)
            ..style = PaintingStyle.stroke
            ..strokeWidth = strokeWidth * 0.7,
        );
      }

      canvas.drawCircle(
        center,
        3.5 * progress + 1.0,
        Paint()
          ..color = color.withValues(alpha: progress.clamp(0.3, 1.0))
          ..style = PaintingStyle.fill,
      );

      final ir = size.width * 0.17 * progress.clamp(0.4, 1.0);
      canvas.drawPath(
        progress < 0.85
            ? (Path()
                ..moveTo(cx, cy - ir * 0.5)
                ..lineTo(cx, cy + ir * 0.5)
                ..moveTo(cx - ir * 0.6, cy + ir * 0.05)
                ..lineTo(cx, cy + ir * 0.65)
                ..lineTo(cx + ir * 0.6, cy + ir * 0.05))
            : (Path()
                ..moveTo(cx - ir, cy)
                ..lineTo(cx - ir * 0.1, cy + ir * 0.8)
                ..lineTo(cx + ir, cy - ir * 0.5)),
        Paint()
          ..color = color.withValues(alpha: progress.clamp(0.3, 1.0))
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth * 0.9
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(_RipplePainter old) =>
      old.value != value ||
      old.state != state ||
      old.spinAngle != spinAngle ||
      old.color != color;
}
