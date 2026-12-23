import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'phosphor_shim.dart';

import '../theme/leaflog_colors.dart';

/// Shared page transition combining fade with a gentle vertical or horizontal slide.
class LeafPageRoute<T> extends PageRouteBuilder<T> {
  LeafPageRoute({
    required WidgetBuilder builder,
    super.settings,
    bool slideFromBottom = false,
  }) : super(
          transitionDuration: const Duration(milliseconds: 280),
          reverseTransitionDuration: const Duration(milliseconds: 220),
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
            if (reduceMotion) return child;

            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );
            final beginOffset = slideFromBottom
                ? const Offset(0, 0.06)
                : const Offset(0.05, 0);
            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: beginOffset,
                  end: Offset.zero,
                ).animate(curved),
                child: child,
              ),
            );
          },
        );
}

/// Staggered fade + rise entrance that respects reduced-motion preferences.
class FadeSlideEntrance extends StatefulWidget {
  const FadeSlideEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 300),
    this.offsetY = 14.0,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  @override
  State<FadeSlideEntrance> createState() => _FadeSlideEntranceState();
}

class _FadeSlideEntranceState extends State<FadeSlideEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<double> _shift;
  bool _started = false;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _opacity = curved;
    _shift = Tween<double>(begin: widget.offsetY, end: 0).animate(curved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      _controller.value = 1.0;
    } else if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: Offset(0, _shift.value),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Smoothly counts integer values up or down.
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    this.style,
    this.suffix = '',
    this.prefix = '',
    this.duration = const Duration(milliseconds: 420),
  });

  final int value;
  final TextStyle? style;
  final String suffix;
  final String prefix;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    // Screen readers hear the settled value once, not every animated step.
    return Semantics(
      label: '$prefix$value$suffix',
      child: ExcludeSemantics(
        child: reduce
            ? Text('$prefix$value$suffix', style: style)
            : TweenAnimationBuilder<double>(
                tween: Tween<double>(end: value.toDouble()),
                duration: duration,
                curve: Curves.easeOutCubic,
                builder: (context, current, _) {
                  return Text('$prefix${current.round()}$suffix',
                      style: style);
                },
              ),
      ),
    );
  }
}

/// Animated circular progress ring with Soft Sage → Garden Green gradient.
class AnimatedProgressRing extends StatelessWidget {
  const AnimatedProgressRing({
    super.key,
    required this.progress,
    this.size = 64,
    this.strokeWidth = 7,
    this.trackColor,
    this.startColor,
    this.endColor,
    this.child,
    this.duration = const Duration(milliseconds: 520),
  });

  final double progress;
  final double size;
  final double strokeWidth;
  final Color? trackColor;
  final Color? startColor;
  final Color? endColor;
  final Widget? child;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    final scheme = Theme.of(context).colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final track = trackColor ?? scheme.primaryContainer.withValues(alpha: 0.7);
    final cStart = startColor ?? LeafColors.sage;
    final cEnd = endColor ?? LeafColors.secondary;

    Widget buildPaint(double animatedValue) {
      return SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _ProgressRingPainter(
            progress: animatedValue,
            strokeWidth: strokeWidth,
            trackColor: track,
            startColor: cStart,
            endColor: cEnd,
          ),
          child: Center(child: child),
        ),
      );
    }

    final ring = reduce
        ? buildPaint(clamped)
        : TweenAnimationBuilder<double>(
            tween: Tween<double>(end: clamped),
            duration: duration,
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => buildPaint(value),
          );
    return Semantics(
      label: 'Progress ${(clamped * 100).round()} percent',
      child: ring,
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  _ProgressRingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.trackColor,
    required this.startColor,
    required this.endColor,
  });

  final double progress;
  final double strokeWidth;
  final Color trackColor;
  final Color startColor;
  final Color endColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0.001) return;

    final sweep = 2 * math.pi * progress;
    final gradient = SweepGradient(
      startAngle: -math.pi / 2,
      endAngle: 1.5 * math.pi,
      colors: [startColor, endColor],
      transform: const GradientRotation(-math.pi / 2),
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, -math.pi / 2, sweep, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.startColor != startColor ||
        oldDelegate.endColor != endColor;
  }
}

/// Tactile micro-interaction shrinking softly to 0.98 on press.
class BouncyPress extends StatefulWidget {
  const BouncyPress({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scaleDown = 0.98,
    this.borderRadius,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scaleDown;
  final BorderRadius? borderRadius;

  @override
  State<BouncyPress> createState() => _BouncyPressState();
}

class _BouncyPressState extends State<BouncyPress> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final scale = (_pressed && !reduce) ? widget.scaleDown : 1.0;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: widget.onTap == null ? null : (_) => setState(() => _pressed = true),
      onTapUp: widget.onTap == null ? null : (_) => setState(() => _pressed = false),
      onTapCancel: widget.onTap == null ? null : () => setState(() => _pressed = false),
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// Gentle vertical float loop for empty-state illustrations.
class GentleFloat extends StatefulWidget {
  const GentleFloat({
    super.key,
    required this.child,
    this.amplitude = 5.0,
    this.duration = const Duration(milliseconds: 3200),
  });

  final Widget child;
  final double amplitude;
  final Duration duration;

  @override
  State<GentleFloat> createState() => _GentleFloatState();
}

class _GentleFloatState extends State<GentleFloat>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      _controller.stop();
      _controller.value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final offset =
            math.sin(_controller.value * math.pi) * -widget.amplitude;
        return Transform.translate(offset: Offset(0, offset), child: child);
      },
      child: widget.child,
    );
  }
}

/// Animated check button with tactile bounce and fill transition.
class AnimatedCheckCircle extends StatelessWidget {
  const AnimatedCheckCircle({
    super.key,
    required this.checked,
    required this.onTap,
    this.semanticLabel,
    this.accentColor,
    this.size = 32,
  });

  final bool checked;
  final VoidCallback onTap;
  final String? semanticLabel;
  final Color? accentColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fill = accentColor ?? LeafColors.secondary;

    return Semantics(
      button: true,
      checked: checked,
      label: semanticLabel ?? (checked ? 'Completed' : 'Mark complete'),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutBack,
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: checked ? fill : Colors.transparent,
              border: Border.all(
                color: checked ? fill : scheme.outline,
                width: 2,
              ),
            ),
            child: AnimatedScale(
              scale: checked ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              child: const Center(
                child: PhosphorIcon(
                  PhosphorIconsBold.check,
                  size: 17,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Horizontal subtle shake triggered whenever [triggerKey] increments.
class ShakingField extends StatefulWidget {
  const ShakingField({
    super.key,
    required this.triggerCount,
    required this.child,
  });

  final int triggerCount;
  final Widget child;

  @override
  State<ShakingField> createState() => _ShakingFieldState();
}

class _ShakingFieldState extends State<ShakingField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void didUpdateWidget(covariant ShakingField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerCount > oldWidget.triggerCount) {
      final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
      if (!reduce) {
        _controller.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final dx = math.sin(_controller.value * math.pi * 4) *
            6.0 *
            (1.0 - _controller.value);
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}
