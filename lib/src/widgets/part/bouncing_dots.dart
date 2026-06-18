part of '../empty_state_widget.dart';

// ══════════════════════════════════════════════════════════════════
//  BouncingDots
// ══════════════════════════════════════════════════════════════════

class _BouncingDots extends StatelessWidget {
  final AnimationController controller;
  final int count;
  final double dotSize;
  final Color dotColor;
  final double bounceHeight;

  const _BouncingDots({
    required this.controller,
    required this.count,
    required this.dotSize,
    required this.dotColor,
    required this.bounceHeight,
  });

  double _bounceCurve(double t) {
    if (t < 0.4) return math.sin(t / 0.4 * math.pi);
    return 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              final delay = i * 0.16;
              final t = ((controller.value - delay) % 1.0).clamp(0.0, 1.0);
              final bounce = _bounceCurve(t);
              return Transform.translate(
                offset: Offset(0, -bounce * bounceHeight),
                child: Opacity(
                  opacity: 0.3 + bounce * 0.7,
                  child: Container(
                    width: dotSize,
                    height: dotSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: dotColor,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
