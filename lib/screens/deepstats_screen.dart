import 'package:material_ui/material_ui.dart';

import '../domain/logic/deepstats_logic.dart';
import '../state/leaflog_controller.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/deepstats_widgets.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import 'deepstats_form.dart';

/// Per-room and per-species statistics, adherence trend, and consistency.
class DeepStatsScreen extends StatelessWidget {
  const DeepStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Deep statistics')),
      body: Builder(
        builder: (context) {
          final stats = DeepStatsLogic.summarize(
            plants: controller.plants,
            summaries: controller.plantSummaries,
            logs: controller.logs,
            now: controller.now,
          );
          if (controller.plants.isEmpty) {
            return const LeafEmptyState(
              illustration: LeafIllustrationKind.emptyGarden,
              title: 'No statistics yet',
              message:
                  'Add plants and log care, and deep statistics will grow here.',
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              FadeSlideEntrance(
                child: Card.filled(
                  color: theme.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        AnimatedProgressRing(
                          progress: stats.consistencyScore / 100,
                          size: 72,
                          child: AnimatedCounter(
                            value: stats.consistencyScore,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Care consistency',
                                  style: theme.textTheme.titleMedium),
                              Text(
                                'Active days and completed-vs-skipped care '
                                'over the last two weeks.',
                                style: theme.textTheme.bodySmall,
                              ),
                              if (stats.mostCaredPlantName != null)
                                Text(
                                  'Most cared: ${stats.mostCaredPlantName}'
                                  '${stats.leastCaredPlantName == null ? '' : ' · Least: ${stats.leastCaredPlantName}'}',
                                  style: theme.textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text('Weekly adherence', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              FadeSlideEntrance(
                delay: const Duration(milliseconds: 40),
                child: Card.outlined(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: AdherenceChart(points: stats.adherence),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text('Action mix', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              Card.outlined(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ActionMixBar(mix: stats.actionMix),
                ),
              ),
              const SizedBox(height: 20),
              Text('By room', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              for (var i = 0; i < stats.rooms.length; i++)
                FadeSlideEntrance(
                  delay: Duration(milliseconds: 30 * i),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: RoomStatsTile(
                      stats: stats.rooms[i],
                      onTap: () => showRoomDetailSheet(
                        context,
                        stats: stats.rooms[i],
                        plants: controller.activePlants
                            .where((p) =>
                                p.displayRoom == stats.rooms[i].room)
                            .toList(),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text('By species', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              for (var i = 0; i < stats.species.length; i++)
                FadeSlideEntrance(
                  delay: Duration(milliseconds: 30 * i),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SpeciesStatsTile(stats: stats.species[i]),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
