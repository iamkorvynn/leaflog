import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/care_action.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/stat_tile.dart';
import '../widgets/weekly_care_chart.dart';
import 'deepstats_screen.dart';

/// Global care statistics & filterable history log screen.
class HistoryStatsScreen extends StatefulWidget {
  const HistoryStatsScreen({super.key});

  @override
  State<HistoryStatsScreen> createState() => _HistoryStatsScreenState();
}

class _HistoryStatsScreenState extends State<HistoryStatsScreen> {
  CareActionType? _actionFilter;

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final allLogs = controller.logs;
    final stats = controller.statsSummary(filterAction: _actionFilter);
    final filteredLogs = _actionFilter == null
        ? allLogs
        : allLogs.where((l) => l.actionType == _actionFilter).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
          icon: const PhosphorIcon(PhosphorIconsRegular.arrowLeft, size: 22),
        ),
        title: const Text('History & stats'),
        actions: [
          IconButton(
            tooltip: 'Deep statistics',
            onPressed: () => Navigator.of(context).push(
              LeafPageRoute(builder: (_) => const DeepStatsScreen()),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.chartBar, size: 20),
          ),
        ],
      ),
      body: allLogs.isEmpty
          ? const LeafEmptyState(
              illustration: LeafIllustrationKind.emptyHistory,
              title: 'No care logged yet',
              message:
                  'Complete a watering or care task to see your streaks and weekly rhythm.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                LeafTheme.screenPadding,
                8,
                LeafTheme.screenPadding,
                36,
              ),
              children: [
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _actionFilter == null,
                        onSelected: (_) => setState(() => _actionFilter = null),
                      ),
                      for (final action in CareActionType.values) ...[
                        const SizedBox(width: 8),
                        FilterChip(
                          label: Text(action.label),
                          selected: _actionFilter == action,
                          onSelected: (selected) => setState(
                            () => _actionFilter = selected ? action : null,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                FadeSlideEntrance(
                  child: GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.88,
                    children: [
                      StatTile(
                        icon: PhosphorIconsDuotone.fire,
                        label: 'Streak',
                        counterValue: stats.streaks.currentStreakDays,
                        counterSuffix: 'd',
                        accentColor: LeafColors.tertiary,
                      ),
                      StatTile(
                        icon: PhosphorIconsDuotone.calendarCheck,
                        label: 'Last 7d',
                        counterValue: stats.actionsLast7Days,
                        accentColor: LeafColors.secondary,
                      ),
                      StatTile(
                        icon: PhosphorIconsDuotone.sparkle,
                        label: 'Total',
                        counterValue: stats.totalActions,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 60),
                  child: Card(
                    color: scheme.surfaceContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Last 7 days',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          WeeklyCareChart(buckets: stats.weeklyBuckets),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Text('All activity', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                if (filteredLogs.isEmpty)
                  Card(
                    color: scheme.surfaceContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No entries match this filter.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                else
                  for (var i = 0; i < filteredLogs.length; i++) ...[
                    Builder(
                      builder: (context) {
                        final log = filteredLogs[i];
                        final plant = controller.plantById(log.plantId);
                        final plantName = plant?.name ?? 'Plant';
                        return FadeSlideEntrance(
                          delay: Duration(milliseconds: 25 * (i % 8)),
                          child: Card(
                            color: scheme.surfaceContainer,
                            child: ListTile(
                              leading: LeafIcons.duotone(
                                LeafIcons.forCareAction(
                                  log.actionType,
                                  style: PhosphorIconsStyle.duotone,
                                ),
                                size: 20,
                                primaryColor: log.wasSkipped
                                    ? scheme.onSurfaceVariant
                                    : LeafIcons.tintForCareAction(
                                        log.actionType,
                                        scheme,
                                      ),
                              ),
                              title: Text(
                                log.wasSkipped
                                    ? 'Skipped ${log.actionType.label.toLowerCase()} · $plantName'
                                    : '${log.actionType.pastTense} $plantName',
                              ),
                              subtitle: Text(
                                LeafDateUtils.relativePastLabel(
                                  log.performedAt,
                                  now: controller.now,
                                ),
                              ),
                              trailing: IconButton(
                                tooltip: 'Undo / delete entry',
                                onPressed: () => controller.undoCareLog(log.id),
                                icon: const PhosphorIcon(
                                  PhosphorIconsRegular.arrowCounterClockwise,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                  ],
              ],
            ),
    );
  }
}
