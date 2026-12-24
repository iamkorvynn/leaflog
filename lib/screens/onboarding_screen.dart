import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_illustrations.dart';
import 'app_shell.dart';

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.illustration,
    required this.eyebrow,
    required this.title,
    required this.body,
  });

  final LeafIllustrationKind illustration;
  final String eyebrow;
  final String title;
  final String body;
}

const _slides = [
  _OnboardingSlide(
    illustration: LeafIllustrationKind.onboardingCare,
    eyebrow: 'Calm tracking',
    title: 'Care that remembers for you',
    body:
        'Keep watering, light, feeding, and growth notes in one quiet local journal — no account, no clutter.',
  ),
  _OnboardingSlide(
    illustration: LeafIllustrationKind.onboardingSchedule,
    eyebrow: 'Gentle rhythm',
    title: 'Water, light, feed — on schedule',
    body:
        'Log care with a single tap, snooze when soil is still damp, and spot overdue plants at a glance.',
  ),
  _OnboardingSlide(
    illustration: LeafIllustrationKind.onboardingStart,
    eyebrow: 'Yours from day one',
    title: 'Start with one plant',
    body:
        'LeafLog begins completely empty so every leaf, schedule, and milestone belongs to your own space.',
  ),
];

/// Three-screen onboarding with Skip always visible, animated page dots, and
/// parallax botanical illustrations. Ends at the empty Home screen.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  double _pageOffset = 0;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (_pageController.hasClients) {
        setState(() {
          _pageOffset = _pageController.page ?? 0;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final controller = LeafLogScope.of(context);
    await controller.completeOnboarding();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      LeafPageRoute(builder: (_) => const AppShell()),
    );
  }

  void _next() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isLast = _currentPage == _slides.length - 1;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: LeafTheme.screenPadding,
                vertical: 8,
              ),
              child: Row(
                children: [
                  Text(
                    'LeafLog',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontFamily: LeafTheme.displayFont,
                      color: scheme.primary,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _finish,
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  final delta = (index - _pageOffset).clamp(-1.0, 1.0);
                  final parallaxX = reduce ? 0.0 : delta * 36.0;

                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: LeafTheme.screenPadding + 4,
                        vertical: 12,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Transform.translate(
                            offset: Offset(parallaxX, 0),
                            child: LeafIllustration(
                              kind: slide.illustration,
                              size: 210,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            slide.eyebrow.toUpperCase(),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.primary,
                              letterSpacing: 1.1,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            slide.title,
                            style: theme.textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            slide.body,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                LeafTheme.screenPadding,
                8,
                LeafTheme.screenPadding,
                24,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < _slides.length; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 8,
                          width: _currentPage == i ? 28 : 8,
                          decoration: BoxDecoration(
                            color: _currentPage == i
                                ? scheme.primary
                                : LeafColors.sage.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: BouncyPress(
                      onTap: _next,
                      child: FilledButton.icon(
                        onPressed: _next,
                        icon: PhosphorIcon(
                          isLast
                              ? PhosphorIconsRegular.leaf
                              : PhosphorIconsRegular.arrowRight,
                          size: 18,
                        ),
                        label: Text(isLast ? 'Get started' : 'Continue'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
