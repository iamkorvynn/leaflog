import 'package:material_ui/material_ui.dart';

import '../domain/models/achievements_records.dart';
import '../theme/leaflog_colors.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Header card with current/longest care streaks.
class StreakHeaderCard extends StatelessWidget {
  const StreakHeaderCard({
    super.key,
    required this.currentStreak,
    required this.longestStreak,
    required this.unlocked,
    required this.total,
  });

  final int currentStreak;
  final int longestStreak;
  final int unlocked;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.filled(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            AnimatedProgressRing(
              progress: total == 0 ? 0 : unlocked / total,
              size: 72,
              child: Text('$unlocked/$total',
                  style: theme.textTheme.titleSmall),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Wrap(
                spacing: 24,
                runSpacing: 8,
                children: [
                  _stat(context, currentStreak, 'day streak'),
                  _stat(context, longestStreak, 'longest streak'),
                ],
              ),
            ),
            const PhosphorIcon(PhosphorIconsDuotone.fire, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _stat(BuildContext context, int value, String label) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCounter(value: value, style: theme.textTheme.headlineSmall),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

/// One achievement with animated progress toward its target.
class AchievementTile extends StatelessWidget {
  const AchievementTile({super.key, required this.progress, this.onTap});

  final AchievementProgress progress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unlocked = progress.isUnlocked;
    return Card.outlined(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: unlocked
                    ? LeafColors.tertiary.withValues(alpha: 0.3)
                    : theme.colorScheme.surfaceContainerHighest,
                child: PhosphorIcon(
                  unlocked
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsRegular.sparkle,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(progress.definition.title,
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    Text(progress.definition.description,
                        style: theme.textTheme.bodySmall),
                    const SizedBox(height: 8),
                    TweenAnimationBuilder<double>(
                      tween: Tween(end: progress.percent),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) =>
                          LinearProgressIndicator(value: value),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      unlocked
                          ? 'Unlocked'
                          : '${progress.current} of ${progress.definition.target} ${progress.definition.unitLabel}',
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
