part of '../empty_state_widget.dart';

void _initAnimations(_EmptyStateWidgetState state) {
  final widget = state.widget;
  state._floatController = AnimationController(
    vsync: state,
    duration: widget.floatDuration,
  )..repeat(reverse: true);

  state._floatAnim = Tween<double>(begin: 0, end: -widget.floatAmplitude).animate(
    CurvedAnimation(parent: state._floatController, curve: Curves.easeInOut),
  );

  state._pulseController = AnimationController(
    vsync: state,
    duration: widget.pulseDuration,
  )..repeat(reverse: true);

  state._pulse1Anim = Tween<double>(begin: 0.85, end: 1.1).animate(
    CurvedAnimation(parent: state._pulseController, curve: Curves.easeInOut),
  );

  state._pulse2Anim = Tween<double>(begin: 0.88, end: 1.08).animate(
    CurvedAnimation(
      parent: state._pulseController,
      curve: const Interval(0.15, 1.0, curve: Curves.easeInOut),
    ),
  );

  state._dotController = AnimationController(
    vsync: state,
    duration: widget.dotDuration,
  )..repeat();

  state._fadeController = AnimationController(
    vsync: state,
    duration: widget.fadeDuration,
  )..forward();

  state._fadeAnim = CurvedAnimation(parent: state._fadeController, curve: Curves.easeOut);
}

void _reinitAnimations(_EmptyStateWidgetState state, EmptyStateWidget old) {
  final widget = state.widget;
  if (old.floatDuration != widget.floatDuration ||
      old.pulseDuration != widget.pulseDuration ||
      old.dotDuration != widget.dotDuration ||
      old.fadeDuration != widget.fadeDuration ||
      old.floatAmplitude != widget.floatAmplitude) {
    state._floatController.dispose();
    state._pulseController.dispose();
    state._dotController.dispose();
    state._fadeController.dispose();
    _initAnimations(state);
  }
}
