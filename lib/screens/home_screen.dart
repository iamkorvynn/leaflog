import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/plant_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/plant_card.dart';
import '../widgets/task_row.dart';
import 'achievements_screen.dart';
import 'add_edit_plant_screen.dart';
import 'garden_hub_screen.dart';
import 'history_stats_screen.dart';
import 'plant_detail_screen.dart';

/// Home dashboard showing an empty garden on first launch, or today's animated
/// care counters, task strip, rooms row, and 2-column plants grid once populated.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onNavigateTab,
    this.onSelectRoom,
  });

  final ValueChanged<int>? onNavigateTab;
  final ValueChanged<String>? onSelectRoom;

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final now = controller.now;
    final greetingBase = LeafDateUtils.greetingForHour(now.hour);
    final greetingName = controller.preferences.defaultGreetingName?.trim();
    final greeting = (greetingName != null && greetingName.isNotEmpty)
        ? '$greetingBase, $greetingName'
        : greetingBase;

    final activePlants = controller.activePlants;
    final summaries = controller.plantSummaries
        .where((s) => !s.plant.isArchived)
        .toList();
    final tasks = controller.actionableTasks;
    final rooms = controller.plantCountsByRoom;

    Future<void> openAddPlant() async {
      await Navigator.of(context).push(
        LeafPageRoute(
          slideFromBottom: true,
          builder: (_) => const AddEditPlantScreen(),
        ),
      );
    }

    Future<void> completeTask(ScheduledTask task) async {
      final logId = await controller.completeCareAction(
        plantId: task.plant.id,
        action: task.schedule.actionType,
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              '${task.schedule.actionType.pastTense} ${task.plant.name}',
            ),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () => controller.undoCareLog(logId),
            ),
          ),
        );
    }

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  LeafTheme.screenPadding,
                  16,
                  LeafTheme.screenPadding,
                  8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LeafDateUtils.formatShortDate(now, now: now)
                                .toUpperCase(),
                            style: theme.textTheme.labelSmall?.copyWith(
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            greeting,
                            style: theme.textTheme.headlineMedium,
                          ),
                        ],
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Streaks & achievements',
                      onPressed: () {
                        Navigator.of(context).push(
                          LeafPageRoute(
                            builder: (_) => const AchievementsScreen(),
                          ),
                        );
                      },
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.sparkle,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: 'Garden tools',
                      onPressed: () {
                        Navigator.of(context).push(
                          LeafPageRoute(
                            builder: (_) => const GardenHubScreen(),
                          ),
                        );
                      },
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.squaresFour,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: 'Care stats & history',
                      onPressed: () {
                        Navigator.of(context).push(
                          LeafPageRoute(
                            builder: (_) => const HistoryStatsScreen(),
                          ),
                        );
                      },
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.chartBar,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (activePlants.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: LeafEmptyState(
                  illustration: LeafIllustrationKind.emptyGarden,
                  title: 'No plants yet',
                  message:
                      'Add your first plant and LeafLog will track its care.',
                  actionLabel: 'Add plant',
                  actionIcon: PhosphorIconsRegular.plus,
                  onAction: openAddPlant,
                ),
              )
            else ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    LeafTheme.screenPadding,
                    12,
                    LeafTheme.screenPadding,
                    0,
                  ),
                  child: FadeSlideEntrance(
                    child: _TodaySummaryCard(
                      dueToday: controller.dueTodayOnlyCount,
                      overdue: controller.overdueCount,
                      doneToday: controller.doneTodayCount,
                      progress: controller.todayProgress,
                      onOpenToday: () => onNavigateTab?.call(2),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    LeafTheme.screenPadding,
                    LeafTheme.sectionGap,
                    LeafTheme.screenPadding,
                    12,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Today's tasks",
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      if (tasks.isNotEmpty)
                        TextButton(
                          onPressed: () => onNavigateTab?.call(2),
                          child: const Text('See all'),
                        ),
                    ],
                  ),
                ),
              ),
              if (tasks.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: LeafTheme.screenPadding,
                    ),
                    child: Card(
                      color: scheme.surfaceContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: LeafColors.sage.withValues(alpha: 0.3),
                              ),
                              child: const Center(
                                child: PhosphorIcon(
                                  PhosphorIconsFill.checkCircle,
                                  color: LeafColors.secondary,
                                  size: 22,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Every plant is caught up for today.',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: LeafTheme.screenPadding,
                  ),
                  sliver: SliverList.separated(
                    itemCount: tasks.length > 3 ? 3 : tasks.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return FadeSlideEntrance(
                        delay: Duration(milliseconds: 40 * (index + 1)),
                        child: CareTaskRow(
                          task: task,
                          now: now,
                          onComplete: () => completeTask(task),
                          onTap: () => Navigator.of(context).push(
                            LeafPageRoute(
                              builder: (_) =>
                                  PlantDetailScreen(plantId: task.plant.id),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (rooms.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      LeafTheme.screenPadding,
                      LeafTheme.sectionGap,
                      LeafTheme.screenPadding,
                      12,
                    ),
                    child: Text('Rooms', style: theme.textTheme.titleLarge),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 44,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: LeafTheme.screenPadding,
                      ),
                      scrollDirection: Axis.horizontal,
                      itemCount: rooms.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final entry = rooms.entries.elementAt(index);
                        return ActionChip(
                          avatar: PhosphorIcon(
                            PhosphorIconsRegular.houseLine,
                            size: 16,
                            color: scheme.primary,
                          ),
                          label: Text('${entry.key} (${entry.value})'),
                          onPressed: () {
                            onSelectRoom?.call(entry.key);
                            onNavigateTab?.call(1);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    LeafTheme.screenPadding,
                    LeafTheme.sectionGap,
                    LeafTheme.screenPadding,
                    12,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'My plants',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      TextButton(
                        onPressed: () => onNavigateTab?.call(1),
                        child: Text('View all (${summaries.length})'),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  LeafTheme.screenPadding,
                  0,
                  LeafTheme.screenPadding,
                  104,
                ),
                sliver: SliverGrid.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: LeafTheme.cardGap,
                    mainAxisSpacing: LeafTheme.cardGap,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: summaries.length,
                  itemBuilder: (context, index) {
                    final summary = summaries[index];
                    return FadeSlideEntrance(
                      delay: Duration(milliseconds: 40 * (index % 6)),
                      child: PlantGridCard(
                        summary: summary,
                        now: now,
                        onTap: () => Navigator.of(context).push(
                          LeafPageRoute(
                            builder: (_) =>
                                PlantDetailScreen(plantId: summary.plant.id),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TodaySummaryCard extends StatelessWidget {
  const _TodaySummaryCard({
    required this.dueToday,
    required this.overdue,
    required this.doneToday,
    required this.progress,
    required this.onOpenToday,
  });

  final int dueToday;
  final int overdue;
  final int doneToday;
  final double progress;
  final VoidCallback onOpenToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final pct = (progress * 100).round();

    return BouncyPress(
      onTap: onOpenToday,
      child: Card(
        color: scheme.primaryContainer.withValues(alpha: 0.58),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              AnimatedProgressRing(
                progress: progress,
                size: 74,
                strokeWidth: 8,
                trackColor: scheme.surface.withValues(alpha: 0.65),
                child: AnimatedCounter(
                  value: pct,
                  suffix: '%',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Care snapshot',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _MiniCounter(
                          label: 'Due',
                          value: dueToday,
                          color: scheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 16),
                        _MiniCounter(
                          label: 'Overdue',
                          value: overdue,
                          color: overdue > 0
                              ? scheme.error
                              : scheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 16),
                        _MiniCounter(
                          label: 'Done',
                          value: doneToday,
                          color: scheme.onPrimaryContainer,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PhosphorIcon(
                PhosphorIconsRegular.caretRight,
                color: scheme.onPrimaryContainer,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniCounter extends StatelessWidget {
  const _MiniCounter({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCounter(
          value: value,
          style: theme.textTheme.titleLarge?.copyWith(color: color),
        ),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}
