part of '../my_refresh_indicator.dart';

class _ArcPainter extends CustomPainter {
  const _ArcPainter({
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

  static const _startAngle = -pi / 2;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - strokeWidth;
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = color.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    final arcPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final isLoading = state == IndicatorState.loading;
    final isComplete = state == IndicatorState.complete;

    if (isLoading || isComplete) {
      final sweepAngle = isComplete ? 2 * pi : _breathingSweep();
      canvas.drawArc(rect, spinAngle + _startAngle, sweepAngle, false, arcPaint);

      canvas.drawArc(
        rect,
        spinAngle + _startAngle - 0.6,
        0.6,
        false,
        Paint()
          ..color = color.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );

      if (!isComplete) {
        final dotAngle = spinAngle + _startAngle + sweepAngle;
        canvas.drawCircle(
          Offset(
            center.dx + radius * cos(dotAngle),
            center.dy + radius * sin(dotAngle),
          ),
          strokeWidth * 1.2,
          Paint()
            ..color = color
            ..style = PaintingStyle.fill,
        );
      }
      canvas.drawCircle(
        center,
        strokeWidth * 1.1,
        Paint()
          ..color = color.withValues(alpha: 0.7)
          ..style = PaintingStyle.fill,
      );

      if (isComplete) {
        final r = size.width * 0.18;
        canvas.drawPath(
          Path()
            ..moveTo(center.dx - r, center.dy)
            ..lineTo(center.dx - r * 0.2, center.dy + r * 0.8)
            ..lineTo(center.dx + r, center.dy - r * 0.6),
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
      final sweep = progress * 2 * pi * 0.85;
      if (sweep > 0.05) {
        canvas.drawArc(rect, _startAngle, sweep, false, arcPaint);
      }

      if (progress > 0.08) {
        final tipAngle = _startAngle + sweep;
        final tx = center.dx + radius * cos(tipAngle);
        final ty = center.dy + radius * sin(tipAngle);
        final perpAngle = tipAngle + pi / 2;
        final arrowSize = strokeWidth * 2.2;
        final arrowPaint = Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth * 0.9
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(
            tx - arrowSize * cos(perpAngle - 0.5),
            ty - arrowSize * sin(perpAngle - 0.5),
          ),
          Offset(tx, ty),
          arrowPaint,
        );
        canvas.drawLine(
          Offset(
            tx - arrowSize * cos(perpAngle + 0.5),
            ty - arrowSize * sin(perpAngle + 0.5),
          ),
          Offset(tx, ty),
          arrowPaint,
        );
      }

      final ir = size.width * 0.18;
      final iconPaint = Paint()
        ..color = color.withValues(alpha: progress.clamp(0.3, 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth * 0.9
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      canvas.drawPath(
        progress < 0.85
            ? (Path()
                ..moveTo(center.dx, center.dy - ir)
                ..lineTo(center.dx, center.dy + ir)
                ..moveTo(center.dx - ir * 0.7, center.dy + ir * 0.3)
                ..lineTo(center.dx, center.dy + ir)
                ..lineTo(center.dx + ir * 0.7, center.dy + ir * 0.3))
            : (Path()
                ..moveTo(center.dx - ir, center.dy)
                ..lineTo(center.dx - ir * 0.15, center.dy + ir * 0.75)
                ..lineTo(center.dx + ir, center.dy - ir * 0.55)),
        iconPaint,
      );
    }
  }

  double _breathingSweep() =>
      pi + (pi * 2 / 3) * ((sin(spinAngle * 1.5) + 1) / 2);

  @override
  bool shouldRepaint(_ArcPainter old) =>
      old.value != value ||
      old.state != state ||
      old.spinAngle != spinAngle ||
      old.color != color;
}
