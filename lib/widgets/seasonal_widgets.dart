import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/seasonal_logic.dart';
import '../domain/models/seasonal_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';
import 'phosphor_shim.dart';

/// Returns the duotone Phosphor icon representing [season].
PhosphorIconData seasonDuotoneIcon(Season season) {
  switch (season) {
    case Season.spring:
      return PhosphorIconsDuotone.plant;
    case Season.summer:
      return PhosphorIconsDuotone.sun;
    case Season.autumn:
      return PhosphorIconsDuotone.leaf;
    case Season.winter:
      return PhosphorIconsDuotone.moon;
  }
}

/// Returns the regular Phosphor icon representing [season].
PhosphorIconData seasonRegularIcon(Season season) {
  switch (season) {
    case Season.spring:
      return PhosphorIconsRegular.plant;
    case Season.summer:
      return PhosphorIconsRegular.sun;
    case Season.autumn:
      return PhosphorIconsRegular.leaf;
    case Season.winter:
      return PhosphorIconsRegular.moon;
  }
}

/// Returns the palette accent tint associated with [season].
Color seasonAccentColor(Season season, ColorScheme scheme) {
  switch (season) {
    case Season.spring:
      return LeafColors.secondary;
    case Season.summer:
      return LeafColors.tertiary;
    case Season.autumn:
      return scheme.primary;
    case Season.winter:
      return LeafColors.sage;
  }
}

/// Formats a multiplier cleanly (e.g. `1.4` -> `×1.4`, `2.0` -> `×2.0`, `0.85` -> `×0.85`).
String formatSeasonMultiplier(double multiplier) {
  final rounded = multiplier.toStringAsFixed(
    multiplier == multiplier.roundToDouble() ? 1 : 2,
  );
  final trimmed = rounded.endsWith('0') && rounded.length > 3
      ? rounded.substring(0, rounded.length - 1)
      : rounded;
  return '×$trimmed';
}

/// Hero summary card displaying the active season, animated progress ring,
/// hemisphere/month range, description, and countdown to the next season.
class SeasonHeaderCard extends StatelessWidget {
  const SeasonHeaderCard({
    super.key,
    required this.season,
    required this.hemisphere,
    required this.progress,
    required this.daysRemaining,
    required this.nextSeasonStart,
    required this.now,
  });

  final Season season;
  final Hemisphere hemisphere;
  final double progress;
  final int daysRemaining;
  final DateTime nextSeasonStart;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final clamped = progress.clamp(0.0, 1.0);
    final pct = (clamped * 100).round();
    final nextSeason = SeasonalLogic.seasonForDate(nextSeasonStart, hemisphere);
    final monthsLabel = SeasonalLogic.seasonMonthsLabel(season, hemisphere);
    final nextDateLabel = LeafDateUtils.formatShortDate(
      nextSeasonStart,
      now: now,
    );

    return Semantics(
      container: true,
      label:
          '${season.label}, ${hemisphere.label} hemisphere, $monthsLabel. $pct percent complete. $daysRemaining days until ${nextSeason.label}.',
      child: Card(
        color: scheme.primaryContainer.withValues(alpha: 0.6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            LeafIcons.duotone(
                              seasonDuotoneIcon(season),
                              size: 20,
                              primaryColor: scheme.onPrimaryContainer,
                              secondaryColor: LeafColors.sage,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                '${hemisphere.label} · $monthsLabel'
                                    .toUpperCase(),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onPrimaryContainer.withValues(
                                    alpha: 0.8,
                                  ),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          season.label,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedCounter(
                              value: daysRemaining,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                daysRemaining == 1
                                    ? 'day to ${nextSeason.label} ($nextDateLabel)'
                                    : 'days to ${nextSeason.label} ($nextDateLabel)',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onPrimaryContainer.withValues(
                                    alpha: 0.86,
                                  ),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  AnimatedProgressRing(
                    progress: clamped,
                    size: 76,
                    strokeWidth: 8,
                    trackColor: scheme.surface.withValues(alpha: 0.55),
                    startColor: LeafColors.sage,
                    endColor:
                        seasonAccentColor(season, scheme) == LeafColors.sage
                        ? LeafColors.secondary
                        : seasonAccentColor(season, scheme),
                    child: AnimatedCounter(
                      value: pct,
                      suffix: '%',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                season.description,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onPrimaryContainer.withValues(alpha: 0.92),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Card listing concise care priorities for the active season.
class SeasonalCareFocusCard extends StatelessWidget {
  const SeasonalCareFocusCard({super.key, required this.season});

  final Season season;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                LeafIcons.duotone(
                  PhosphorIconsDuotone.sparkle,
                  size: 20,
                  primaryColor: scheme.primary,
                  secondaryColor: LeafColors.sage,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${season.label} care focus',
                    style: theme.textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < season.careFocus.length; i++) ...[
              if (i > 0) const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: PhosphorIcon(
                      PhosphorIconsFill.checkCircle,
                      size: 16,
                      color: LeafColors.secondary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      season.careFocus[i],
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Section header grouping upcoming seasonal tasks by month and year.
class MonthSectionHeader extends StatelessWidget {
  const MonthSectionHeader({
    super.key,
    required this.monthDate,
    required this.taskCount,
  });

  final DateTime monthDate;
  final int taskCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final label = SeasonalLogic.monthYearLabel(monthDate);

    return Semantics(
      header: true,
      label: '$label, $taskCount ${taskCount == 1 ? 'task' : 'tasks'}',
      child: Row(
        children: [
          Flexible(
            child: Text(
              label,
              style: theme.textTheme.titleLarge,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(999),
            ),
            child: AnimatedCounter(
              value: taskCount,
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Interactive row card for an upcoming seasonal care task.
class SeasonalTaskTile extends StatelessWidget {
  const SeasonalTaskTile({
    super.key,
    required this.task,
    required this.now,
    this.onTap,
  });

  final SeasonalTask task;
  final DateTime now;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final multiplier = SeasonalLogic.intervalMultiplier(
      task.season,
      task.action,
    );
    final pacingLabel = multiplier == 1.0
        ? 'Standard pace'
        : 'Pace ${formatSeasonMultiplier(multiplier)}';
    final dueLabel = LeafDateUtils.formatShortDate(task.dueDate, now: now);
    final relativeLabel = LeafDateUtils.relativeDueLabel(
      task.dueDate,
      now: now,
    );
    final tint = LeafIcons.tintForCareAction(task.action, scheme);

    return Semantics(
      button: onTap != null,
      label:
          '${task.plantName}, ${task.action.label}, due $dueLabel ($relativeLabel), ${task.season.label}, $pacingLabel',
      child: BouncyPress(
        onTap: onTap,
        child: Card(
          color: scheme.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LeafColors.sage.withValues(alpha: 0.24),
                  ),
                  child: Center(
                    child: LeafIcons.duotone(
                      LeafIcons.forCareAction(
                        task.action,
                        style: PhosphorIconsStyle.duotone,
                      ),
                      size: 20,
                      primaryColor: tint,
                      secondaryColor: LeafColors.sage,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final titleColumn = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.plantName,
                            style: theme.textTheme.titleSmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${task.action.label} · ${task.season.label} · $pacingLabel',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      );
                      final dueBadge = Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer.withValues(
                            alpha: 0.85,
                          ),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          dueLabel,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onPrimaryContainer,
                            letterSpacing: 0.1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                      final relativeText = Text(
                        relativeLabel,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: scheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      );

                      final useStacked =
                          constraints.maxWidth < 200 ||
                          MediaQuery.textScalerOf(context).scale(14) > 20;
                      if (useStacked) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            titleColumn,
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [dueBadge, relativeText],
                            ),
                          ],
                        );
                      }

                      final trailingMaxWidth = constraints.maxWidth > 10
                          ? (constraints.maxWidth - 10) * 0.55
                          : 0.0;
                      return Row(
                        children: [
                          Expanded(child: titleColumn),
                          const SizedBox(width: 10),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: trailingMaxWidth,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                dueBadge,
                                const SizedBox(height: 2),
                                relativeText,
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                if (onTap != null) ...[
                  const SizedBox(width: 4),
                  PhosphorIcon(
                    PhosphorIconsRegular.caretRight,
                    size: 16,
                    color: scheme.onSurfaceVariant,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
