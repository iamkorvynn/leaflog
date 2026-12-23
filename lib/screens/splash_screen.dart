import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_illustrations.dart';
import 'app_shell.dart';
import 'onboarding_screen.dart';

/// Animated botanical splash screen that waits for DB hydration and routes
/// either to 3-step onboarding (first launch) or the main app shell.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _minDelayTimer;
  bool _navigated = false;
  bool _minDelayElapsed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();

    _minDelayTimer = Timer(const Duration(milliseconds: 650), () {
      _minDelayElapsed = true;
      _maybeNavigate();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _maybeNavigate();
  }

  void _maybeNavigate() {
    if (_navigated || !_minDelayElapsed || !mounted) return;
    final controller = LeafLogScope.of(context);
    if (!controller.isLoaded) return;

    _navigated = true;
    final destination = controller.preferences.onboardingCompleted
        ? const AppShell()
        : const OnboardingScreen();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, _, _) => destination,
        transitionsBuilder: (context, animation, _, child) {
          final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
          if (reduce) return child;
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  void dispose() {
    _minDelayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = LeafLogScope.of(context);
    if (controller.isLoaded && _minDelayElapsed && !_navigated) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _maybeNavigate());
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final curved = Curves.easeOutCubic.transform(_controller.value);
            return Opacity(
              opacity: curved,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LeafIllustration(
                    kind: LeafIllustrationKind.splashMark,
                    size: 136,
                    progress: curved,
                  ),
                  const SizedBox(height: 20),
                  FadeSlideEntrance(
                    delay: const Duration(milliseconds: 120),
                    offsetY: 8,
                    child: Text(
                      'LeafLog',
                      style: theme.textTheme.displayLarge?.copyWith(
                        fontFamily: LeafTheme.displayFont,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  FadeSlideEntrance(
                    delay: const Duration(milliseconds: 220),
                    offsetY: 6,
                    child: Text(
                      'Calm care for every leaf',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
