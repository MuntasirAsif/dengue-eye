import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedSection extends StatelessWidget {
  const AnimatedSection({
    super.key,
    required this.child,
    this.delay = 0,
    this.duration = 400,
  });

  final Widget child;
  final int delay;
  final int duration;

  @override
  Widget build(BuildContext context) => child.animate(
    delay: delay.ms,
  ).fadeIn(
    duration: duration.ms,
    curve: Curves.easeOutCubic,
  ).slideY(
    begin: 0.08,
    duration: duration.ms,
    curve: Curves.easeOutCubic,
  );
}

class AnimatedSectionX extends StatelessWidget {
  const AnimatedSectionX({
    super.key,
    required this.child,
    this.delay = 0,
    this.duration = 400,
  });

  final Widget child;
  final int delay;
  final int duration;

  @override
  Widget build(BuildContext context) => child.animate(
    delay: delay.ms,
  ).fadeIn(
    duration: duration.ms,
    curve: Curves.easeOutCubic,
  ).slideX(
    begin: -0.05,
    duration: duration.ms,
    curve: Curves.easeOutCubic,
  );
}

class AnimatedCard extends StatelessWidget {
  const AnimatedCard({
    super.key,
    required this.child,
    this.delay = 0,
    this.duration = 400,
  });

  final Widget child;
  final int delay;
  final int duration;

  @override
  Widget build(BuildContext context) => child.animate(
    delay: delay.ms,
  ).fadeIn(
    duration: duration.ms,
    curve: Curves.easeOutCubic,
  ).scale(
    begin: const Offset(0.95, 0.95),
    duration: duration.ms,
    curve: Curves.easeOutCubic,
  );
}

class StaggeredColumn extends StatelessWidget {
  const StaggeredColumn({
    super.key,
    required this.children,
    this.stagger = 60,
    this.duration = 350,
    this.crossAxisAlignment,
    this.mainAxisSize,
  });

  final List<Widget> children;
  final int stagger;
  final int duration;
  final CrossAxisAlignment? crossAxisAlignment;
  final MainAxisSize? mainAxisSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
      mainAxisSize: mainAxisSize ?? MainAxisSize.max,
      children: [
        for (var i = 0; i < children.length; i++)
          children[i].animate(
            delay: (i * stagger).ms,
          ).fadeIn(
            duration: duration.ms,
            curve: Curves.easeOutCubic,
          ).slideY(
            begin: 0.06,
            duration: duration.ms,
            curve: Curves.easeOutCubic,
          ),
      ],
    );
  }
}

class AnimatedBadge extends StatelessWidget {
  const AnimatedBadge({
    super.key,
    required this.child,
    this.delay = 0,
  });

  final Widget child;
  final int delay;

  @override
  Widget build(BuildContext context) => child.animate(
    delay: delay.ms,
  ).fadeIn(duration: 300.ms).slideX(begin: 0.05);
}

class StaggeredListView extends StatelessWidget {
  const StaggeredListView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.stagger = 50,
    this.duration = 300,
  });

  final int itemCount;
  final Widget Function(BuildContext, int) itemBuilder;
  final int stagger;
  final int duration;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < itemCount; i++)
          itemBuilder(context, i).animate(
            delay: (i * stagger).ms,
          ).fadeIn(
            duration: duration.ms,
            curve: Curves.easeOutCubic,
          ).slideY(
            begin: 0.06,
            duration: duration.ms,
            curve: Curves.easeOutCubic,
          ),
      ],
    );
  }
}
