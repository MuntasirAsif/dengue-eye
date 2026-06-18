part of '../my_refresh_indicator.dart';

class _OrbitalPainter extends CustomPainter {
  const _OrbitalPainter({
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
        for (final r in [maxR - strokeWidth, maxR * 0.55]) {
          canvas.drawCircle(
            center,
            r,
            Paint()
              ..color = color.withValues(alpha: 0.1)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.0,
          );
        }

        const outerN = 4;
        for (int i = 0; i < outerN; i++) {
          final baseA = spinAngle + i * (2 * pi / outerN);
          for (int t = 1; t <= 4; t++) {
            canvas.drawCircle(
              Offset(
                cx + (maxR - strokeWidth) * cos(baseA - t * 0.22),
                cy + (maxR - strokeWidth) * sin(baseA - t * 0.22),
              ),
              1.8,
              Paint()
                ..color = color.withValues(alpha: 0.07 * t)
                ..style = PaintingStyle.fill,
            );
          }
          canvas.drawCircle(
            Offset(
              cx + (maxR - strokeWidth) * cos(baseA),
              cy + (maxR - strokeWidth) * sin(baseA),
            ),
            strokeWidth * 1.2,
            Paint()
              ..color = color
              ..style = PaintingStyle.fill,
          );
        }

        for (int i = 0; i < 2; i++) {
          final a = -spinAngle * 1.4 + i * pi;
          canvas.drawCircle(
            Offset(cx + maxR * 0.55 * cos(a), cy + maxR * 0.55 * sin(a)),
            strokeWidth * 0.85,
            Paint()
              ..color = color.withValues(alpha: 0.75)
              ..style = PaintingStyle.fill,
          );
        }
      }

      final pulse = isComplete ? 1.0 : 1.0 + 0.15 * sin(spinAngle * 3);
      canvas.drawCircle(
        center,
        strokeWidth * 1.6 * pulse,
        Paint()
          ..color = color.withValues(alpha: 0.9)
          ..style = PaintingStyle.fill,
      );

      if (isComplete) {
        for (int i = 0; i < 12; i++) {
          final a = (i / 12) * 2 * pi;
          final inner = i.isEven ? maxR * 0.38 : maxR * 0.52;
          final outer = i.isEven ? maxR * 0.72 : maxR * 0.62;
          canvas.drawLine(
            Offset(cx + inner * cos(a), cy + inner * sin(a)),
            Offset(cx + outer * cos(a), cy + outer * sin(a)),
            Paint()
              ..color = color.withValues(alpha: i.isEven ? 0.8 : 0.35)
              ..strokeWidth = i.isEven ? 1.8 : 1.1
              ..strokeCap = StrokeCap.round,
          );
        }
        canvas.drawCircle(
          center,
          maxR * 0.35,
          Paint()
            ..color = color
            ..style = PaintingStyle.fill,
        );
        final r = maxR * 0.16;
        canvas.drawPath(
          Path()
            ..moveTo(cx - r, cy)
            ..lineTo(cx - r * 0.1, cy + r * 0.85)
            ..lineTo(cx + r, cy - r * 0.5),
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = strokeWidth
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }
    } else {
      final p = value.clamp(0.0, 1.0);
      final orbitR = maxR * 0.5 + p * maxR * 0.4;
      canvas.drawCircle(
        center,
        orbitR,
        Paint()
          ..color = color.withValues(alpha: 0.15)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );

      const n = 5;
      for (int i = 0; i < n; i++) {
        final a = (i / n) * 2 * pi - pi / 2;
        final dotR = strokeWidth * (0.5 + p);
        canvas.drawCircle(
          Offset(cx + orbitR * cos(a), cy + orbitR * sin(a)),
          dotR,
          Paint()
            ..color = color.withValues(alpha: 0.3 + 0.7 * (i / n) * p)
            ..style = PaintingStyle.fill,
        );
      }

      final ir = size.width * 0.16 * p.clamp(0.4, 1.0);
      canvas.drawPath(
        p < 0.85
            ? (Path()
                ..moveTo(cx, cy - ir)
                ..lineTo(cx, cy + ir)
                ..moveTo(cx - ir * 0.65, cy + ir * 0.3)
                ..lineTo(cx, cy + ir)
                ..lineTo(cx + ir * 0.65, cy + ir * 0.3))
            : (Path()
                ..moveTo(cx - ir, cy)
                ..lineTo(cx - ir * 0.1, cy + ir * 0.8)
                ..lineTo(cx + ir, cy - ir * 0.5)),
        Paint()
          ..color = color.withValues(alpha: p.clamp(0.3, 1.0))
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth * 0.9
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(_OrbitalPainter old) =>
      old.value != value ||
      old.state != state ||
      old.spinAngle != spinAngle ||
      old.color != color;
}
