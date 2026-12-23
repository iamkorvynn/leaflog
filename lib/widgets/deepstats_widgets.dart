import 'package:material_ui/material_ui.dart';

import '../domain/models/care_action.dart';
import '../domain/models/deepstats_records.dart';
import '../theme/leaflog_colors.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';
import 'phosphor_shim.dart';

/// Animated weekly adherence bars (completed vs skipped).
class AdherenceChart extends StatelessWidget {
  const AdherenceChart({super.key, required this.points});

  final List<AdherencePoint> points;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final maxTotal = points.fold(1, (m, p) => p.total > m ? p.total : m);
    return Semantics(
      label:
          'Weekly adherence chart, ${points.length} weeks, latest ${points.isEmpty ? 100 : points.last.adherencePercent.round()} percent',
      child: SizedBox(
        height: 132,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final point in points)
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      point.total == 0
                          ? '–'
                          : '${point.adherencePercent.round()}%',
                      style: theme.textTheme.labelSmall,
                    ),
                    const SizedBox(height: 4),
                    TweenAnimationBuilder<double>(
                      tween: Tween(end: point.total / maxTotal),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) {
                        final height = 8 + 72 * value;
                        final completedShare = point.total == 0
                            ? 1.0
                            : point.completed / point.total;
                        return Container(
                          width: 18,
                          height: height,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: LeafColors.tertiary
                                .withValues(alpha: 0.55),
                          ),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: 18,
                              height: height * completedShare,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: LeafColors.secondary,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${point.weekStart.day}/${point.weekStart.month}',
                      style: theme.textTheme.labelSmall,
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

/// Segmented bar showing the share of each care action type.
class ActionMixBar extends StatelessWidget {
  const ActionMixBar({super.key, required this.mix});

  final Map<CareActionType, double> mix;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (mix.isEmpty) {
      return Text('No care logged yet.', style: theme.textTheme.bodySmall);
    }
    final entries = mix.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Row(
            children: [
              for (final entry in entries)
                Expanded(
                  flex: (entry.value * 1000).round().clamp(1, 1000),
                  child: Container(
                    height: 16,
                    color: LeafIcons.tintForCareAction(
                      entry.key,
                      theme.colorScheme,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 4,
          children: [
            for (final entry in entries)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PhosphorIcon(
                    LeafIcons.forCareAction(entry.key),
                    size: 14,
                    color:
                        LeafIcons.tintForCareAction(entry.key, theme.colorScheme),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${entry.key.label} ${(entry.value * 100).round()}%',
                    style: theme.textTheme.labelSmall,
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

/// Row for one room's stats.
class RoomStatsTile extends StatelessWidget {
  const RoomStatsTile({super.key, required this.stats, this.onTap});

  final RoomStats stats;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.outlined(
      child: ListTile(
        leading: AnimatedProgressRing(
          progress: stats.avgHealthPercent / 100,
          size: 44,
          strokeWidth: 5,
          child: Text('${stats.avgHealthPercent}',
              style: theme.textTheme.labelSmall),
        ),
        title: Text(stats.room,
            maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${stats.plantCount} plants · ${stats.overdueCount} overdue · '
          '${stats.actionsLast30Days} actions in 30 days',
        ),
        trailing: onTap == null
            ? null
            : const PhosphorIcon(PhosphorIconsRegular.caretRight, size: 18),
        onTap: onTap,
      ),
    );
  }
}

/// Row for one species' stats.
class SpeciesStatsTile extends StatelessWidget {
  const SpeciesStatsTile({super.key, required this.stats});

  final SpeciesStats stats;

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: ListTile(
        leading: const PhosphorIcon(PhosphorIconsRegular.leaf, size: 22),
        title: Text(stats.species,
            maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${stats.plantCount} plants · ${stats.avgHealthPercent}% avg health',
        ),
      ),
    );
  }
}
