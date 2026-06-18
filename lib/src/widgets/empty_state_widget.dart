import 'package:flutter/material.dart';
import 'dart:math' as math;

part 'part/bouncing_dots.dart';
part 'part/empty_state_animations.dart';
part 'part/empty_state_builders.dart';

/// An animated empty state widget with fully customizable icon, title,
/// subtitle, button, and bouncing dots. Every element can be shown/hidden
/// or styled independently.
class EmptyStateWidget extends StatefulWidget {
  // ── visibility toggles ──────────────────────────────────────────
  final bool showIcon;
  final bool showPulsingRings;
  final bool showTitle;
  final bool showSubtitle;
  final bool showButton;
  final bool showBouncingDots;

  // ── icon ────────────────────────────────────────────────────────
  final IconData icon;
  final double iconSize;
  final Color? iconColor;
  final double iconCircleSize;
  final Color? iconCircleColor;
  final Color? iconCircleBorderColor;
  final double floatAmplitude;
  final Duration floatDuration;

  // ── rings ───────────────────────────────────────────────────────
  final Color? ringColor;
  final Duration pulseDuration;

  // ── title ───────────────────────────────────────────────────────
  final String title;
  final TextStyle? titleStyle;

  // ── subtitle ────────────────────────────────────────────────────
  final String subtitle;
  final TextStyle? subtitleStyle;
  final int subtitleMaxLines;

  // ── button ──────────────────────────────────────────────────────
  final String buttonLabel;
  final TextStyle? buttonTextStyle;
  final Color? buttonForegroundColor;
  final Color? buttonBorderColor;
  final double buttonBorderRadius;
  final EdgeInsets buttonPadding;
  final VoidCallback? onAction;

  /// Provide a completely custom button widget; replaces the default OutlinedButton.
  final Widget? customButton;

  // ── dots ────────────────────────────────────────────────────────
  final int dotCount;
  final double dotSize;
  final Color? dotColor;
  final double dotBounceHeight;
  final Duration dotDuration;

  // ── layout ──────────────────────────────────────────────────────
  final EdgeInsets padding;
  final double spacing;

  // ── fade-in ─────────────────────────────────────────────────────
  final Duration fadeDuration;

  const EmptyStateWidget({
    super.key,
    // visibility
    this.showIcon = true,
    this.showPulsingRings = true,
    this.showTitle = true,
    this.showSubtitle = true,
    this.showButton = true,
    this.showBouncingDots = true,
    // icon
    this.icon = Icons.photo_outlined,
    this.iconSize = 30,
    this.iconColor,
    this.iconCircleSize = 80,
    this.iconCircleColor,
    this.iconCircleBorderColor,
    this.floatAmplitude = 12,
    this.floatDuration = const Duration(milliseconds: 3000),
    // rings
    this.ringColor,
    this.pulseDuration = const Duration(milliseconds: 2800),
    // title
    this.title = 'No items yet',
    this.titleStyle,
    // subtitle
    this.subtitle =
        'Your collection is empty. Add your first item to get started.',
    this.subtitleStyle,
    this.subtitleMaxLines = 3,
    // button
    this.buttonLabel = 'Add your first item',
    this.buttonTextStyle,
    this.buttonForegroundColor,
    this.buttonBorderColor,
    this.buttonBorderRadius = 8,
    this.buttonPadding = const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 10,
    ),
    this.onAction,
    this.customButton,
    // dots
    this.dotCount = 3,
    this.dotSize = 5,
    this.dotColor,
    this.dotBounceHeight = 6,
    this.dotDuration = const Duration(milliseconds: 1400),
    // layout
    this.padding = const EdgeInsets.symmetric(vertical: 48, horizontal: 32),
    this.spacing = 24,
    // fade
    this.fadeDuration = const Duration(milliseconds: 600),
  });

  @override
  State<EmptyStateWidget> createState() => _EmptyStateWidgetState();
}

class _EmptyStateWidgetState extends State<EmptyStateWidget>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _pulseController;
  late AnimationController _dotController;
  late AnimationController _fadeController;

  late Animation<double> _floatAnim;
  late Animation<double> _pulse1Anim;
  late Animation<double> _pulse2Anim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _initAnimations(this);
  }

  @override
  void didUpdateWidget(EmptyStateWidget old) {
    super.didUpdateWidget(old);
    _reinitAnimations(this, old);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _pulseController.dispose();
    _dotController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.05),
          end: Offset.zero,
        ).animate(_fadeAnim),
        child: Center(
          child: Padding(
            padding: widget.padding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: _spaced(this, [
                if (widget.showIcon) _buildIconSection(this, cs),
                if (widget.showTitle) _buildTitle(this, context),
                if (widget.showSubtitle) _buildSubtitle(this, context, cs),
                if (widget.showButton) _buildButton(this, cs),
                if (widget.showBouncingDots) _buildDots(this, cs),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
