// lib/src/widgets/refresh_indicator/my_refresh_indicator.dart

import 'dart:math' show cos, sin, pi;
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

part 'part/refresh_arc_painter.dart';
part 'part/refresh_ripple_painter.dart';
part 'part/refresh_orbital_painter.dart';
part 'part/refresh_wave_painter.dart';

enum RefreshStyle { arc, ripple, orbital, wave }

class MyRefreshIndicator extends StatefulWidget {
  const MyRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
    this.color,
    this.size = 40.0,
    this.indicatorHeight = 80.0,
    this.strokeWidth = 2.5,
    this.style = RefreshStyle.orbital,
  });

  final AsyncCallback onRefresh;
  final Widget child;
  final Color? color;
  final double size;
  final double indicatorHeight;
  final double strokeWidth;
  final RefreshStyle style;

  @override
  State<MyRefreshIndicator> createState() => _MyRefreshIndicatorState();
}

class _MyRefreshIndicatorState extends State<MyRefreshIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat();

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;

    return CustomRefreshIndicator(
      onRefresh: widget.onRefresh,
      builder:
          (BuildContext context, Widget child, IndicatorController controller) {
            return AnimatedBuilder(
              animation: Listenable.merge([_spin, controller]),
              builder: (context, _) {
                final slotHeight = (controller.value * widget.indicatorHeight)
                    .clamp(0.0, widget.indicatorHeight);

                final opacity = controller.value.clamp(0.0, 1.0);
                final isVisible = controller.state != IndicatorState.idle;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRect(
                      child: SizedBox(
                        height: slotHeight,
                        child: isVisible
                            ? Opacity(
                                opacity: opacity,
                                child: Align(
                                  alignment: Alignment.center,
                                  child: CustomPaint(
                                    size: Size(widget.size, widget.size),
                                    painter: _resolvePainter(
                                      value: controller.value,
                                      state: controller.state,
                                      spinAngle: _spin.value * 2 * pi,
                                      color: color,
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                    Expanded(
                      child: IgnorePointer(
                        ignoring: controller.state == IndicatorState.loading,
                        child: child,
                      ),
                    ),
                  ],
                );
              },
            );
          },
      child: widget.child,
    );
  }

  CustomPainter _resolvePainter({
    required double value,
    required IndicatorState state,
    required double spinAngle,
    required Color color,
  }) {
    return switch (widget.style) {
      RefreshStyle.ripple => _RipplePainter(
        value: value,
        state: state,
        spinAngle: spinAngle,
        color: color,
        strokeWidth: widget.strokeWidth,
      ),
      RefreshStyle.orbital => _OrbitalPainter(
        value: value,
        state: state,
        spinAngle: spinAngle,
        color: color,
        strokeWidth: widget.strokeWidth,
      ),
      RefreshStyle.wave => _WavePainter(
        value: value,
        state: state,
        spinAngle: spinAngle,
        color: color,
        strokeWidth: widget.strokeWidth,
      ),
      _ => _ArcPainter(
        value: value,
        state: state,
        spinAngle: spinAngle,
        color: color,
        strokeWidth: widget.strokeWidth,
      ),
    };
  }
}
