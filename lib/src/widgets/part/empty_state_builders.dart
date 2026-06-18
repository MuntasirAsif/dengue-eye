part of '../empty_state_widget.dart';

double _lerpOpacity(double t, double min, double max) =>
    min + (max - min) * ((math.sin(t * math.pi) + 1) / 2);

List<Widget> _spaced(_EmptyStateWidgetState state, List<Widget?> children) {
  final visible = children.whereType<Widget>().toList();
  final result = <Widget>[];
  for (var i = 0; i < visible.length; i++) {
    result.add(visible[i]);
    if (i < visible.length - 1) result.add(SizedBox(height: state.widget.spacing));
  }
  return result;
}

Widget _buildIconSection(_EmptyStateWidgetState state, ColorScheme cs) {
  final widget = state.widget;
  return AnimatedBuilder(
    animation: Listenable.merge([state._floatController, state._pulseController]),
    builder: (context, _) {
      final outerSize = widget.iconCircleSize * 1.75;
      final innerSize = widget.iconCircleSize * 1.375;

      return SizedBox(
        width: outerSize,
        height: outerSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (widget.showPulsingRings)
              Transform.scale(
                scale: state._pulse2Anim.value,
                child: Opacity(
                  opacity: _lerpOpacity(state._pulseController.value, 0.08, 0.18),
                  child: Container(
                    width: outerSize,
                    height: outerSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: widget.ringColor ?? cs.outline,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
            if (widget.showPulsingRings)
              Transform.scale(
                scale: state._pulse1Anim.value,
                child: Opacity(
                  opacity: _lerpOpacity(state._pulseController.value, 0.15, 0.4),
                  child: Container(
                    width: innerSize,
                    height: innerSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: widget.ringColor ?? cs.outline,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
            Transform.translate(
              offset: Offset(0, state._floatAnim.value),
              child: Container(
                width: widget.iconCircleSize,
                height: widget.iconCircleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.iconCircleColor ?? cs.surface,
                  border: Border.all(
                    color: widget.iconCircleBorderColor ?? cs.outline.withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Icon(
                    widget.icon,
                    size: widget.iconSize,
                    color: widget.iconColor ?? cs.primary.withValues(alpha: 0.7),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildTitle(_EmptyStateWidgetState state, BuildContext context) => Text(
  state.widget.title,
  style: state.widget.titleStyle ?? Theme.of(context).textTheme.titleMedium?.copyWith(
    fontWeight: FontWeight.w500,
    fontSize: 18,
  ),
  textAlign: TextAlign.center,
);

Widget _buildSubtitle(_EmptyStateWidgetState state, BuildContext context, ColorScheme cs) => Text(
  state.widget.subtitle,
  style: state.widget.subtitleStyle ?? Theme.of(context).textTheme.bodySmall?.copyWith(
    color: cs.onSurface.withValues(alpha: 0.45),
    height: 1.6,
    fontSize: 13,
  ),
  textAlign: TextAlign.center,
  maxLines: state.widget.subtitleMaxLines,
  overflow: TextOverflow.ellipsis,
);

Widget _buildButton(_EmptyStateWidgetState state, ColorScheme cs) {
  final widget = state.widget;
  if (widget.customButton != null) return widget.customButton!;
  return OutlinedButton(
    onPressed: widget.onAction,
    style: OutlinedButton.styleFrom(
      foregroundColor: widget.buttonForegroundColor ?? cs.primary,
      side: BorderSide(
        color: widget.buttonBorderColor ?? cs.primary,
        width: 1,
      ),
      padding: widget.buttonPadding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(widget.buttonBorderRadius),
      ),
    ),
    child: Text(
      widget.buttonLabel,
      style: widget.buttonTextStyle ?? const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
    ),
  );
}

Widget _buildDots(_EmptyStateWidgetState state, ColorScheme cs) => _BouncingDots(
  controller: state._dotController,
  count: state.widget.dotCount,
  dotSize: state.widget.dotSize,
  dotColor: state.widget.dotColor ?? cs.onSurface.withValues(alpha: 0.3),
  bounceHeight: state.widget.dotBounceHeight,
);
