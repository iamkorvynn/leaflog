import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../domain/models/plant_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/task_row.dart';
import 'add_edit_plant_screen.dart';
import 'plant_detail_screen.dart';
import 'weather_screen.dart';

/// Today's care checklist grouped by action (Water, Mist, Feed, Prune, Repot),
/// with animated progress ring, swipe/tap completion with Undo, and all-done
/// celebratory empty state.
class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hasPlants = controller.activePlants.isNotEmpty;
    final grouped = controller.groupedActionableTasks;
    final doneToday = controller.doneTodayCount;
    final remaining = controller.totalActionableCount;
    final progress = controller.todayProgress;
    final pct = (progress * 100).round();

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
                  12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Today', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 12),
                    FadeSlideEntrance(
                      child: BouncyPress(
                        onTap: () => Navigator.of(context).push(
                          LeafPageRoute(
                            builder: (_) => const WeatherScreen(),
                          ),
                        ),
                        child: Card(
                          color: scheme.surfaceContainerLow,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              LeafTheme.radiusButton,
                            ),
                            side: BorderSide(color: scheme.outlineVariant),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 11,
                            ),
                            child: Row(
                              children: [
                                LeafIcons.duotone(
                                  PhosphorIconsDuotone.cloudRain,
                                  size: 20,
                                  primaryColor: scheme.primary,
                                  secondaryColor: LeafColors.sage,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Weather & watering forecast',
                                    style: theme.textTheme.labelLarge,
                                  ),
                                ),
                                PhosphorIcon(
                                  PhosphorIconsRegular.caretRight,
                                  size: 16,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (hasPlants)
                      FadeSlideEntrance(
                        child: Card(
                          color: scheme.surfaceContainer,
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              children: [
                                AnimatedProgressRing(
                                  progress: progress,
                                  size: 72,
                                  strokeWidth: 8,
                                  child: AnimatedCounter(
                                    value: pct,
                                    suffix: '%',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                ),
                                const SizedBox(width: 18),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        remaining == 0
                                            ? 'All caught up'
                                            : '$remaining ${remaining == 1 ? 'task' : 'tasks'} left',
                                        style: theme.textTheme.titleLarge,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '$doneToday completed today'
                                        '${controller.overdueCount > 0 ? ' · ${controller.overdueCount} overdue' : ''}',
                                        style:
                                            theme.textTheme.bodySmall?.copyWith(
                                          color: controller.overdueCount > 0
                                              ? scheme.error
                                              : scheme.onSurfaceVariant,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (!hasPlants)
              SliverFillRemaining(
                hasScrollBody: false,
                child: LeafEmptyState(
                  illustration: LeafIllustrationKind.emptyGarden,
                  title: 'Nothing scheduled yet',
                  message:
                      'Add a plant and its daily care checklist will appear here.',
                  actionLabel: 'Add plant',
                  onAction: () => Navigator.of(context).push(
                    LeafPageRoute(
                      slideFromBottom: true,
                      builder: (_) => const AddEditPlantScreen(),
                    ),
                  ),
                ),
              )
            else if (grouped.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: LeafEmptyState(
                  illustration: LeafIllustrationKind.allDone,
                  title: doneToday > 0 ? 'All done for today' : 'All calm today',
                  message: doneToday > 0
                      ? 'Every due task is complete. Your plants thank you.'
                      : 'No plants need care today. Enjoy the quiet.',
                  floatIllustration: false,
                ),
              )
            else ...[
              for (final entry in grouped.entries) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      LeafTheme.screenPadding,
                      18,
                      LeafTheme.screenPadding,
                      10,
                    ),
                    child: Row(
                      children: [
                        PhosphorIcon(
                          LeafIcons.forCareAction(
                            entry.key,
                            style: PhosphorIconsStyle.duotone,
                          ),
                          size: 20,
                          color: LeafIcons.tintForCareAction(entry.key, scheme),
                          duotoneSecondaryColor: LeafColors.sage,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          entry.key.groupHeading,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${entry.value.length}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: LeafTheme.screenPadding,
                  ),
                  sliver: SliverList.separated(
                    itemCount: entry.value.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final task = entry.value[index];
                      return FadeSlideEntrance(
                        delay: Duration(milliseconds: 35 * index),
                        child: CareTaskRow(
                          task: task,
                          now: controller.now,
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
              ],
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ],
        ),
      ),
    );
  }
}
