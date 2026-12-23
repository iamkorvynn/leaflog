import 'package:material_ui/material_ui.dart';

import '../data/achievements_repository.dart';
import '../domain/logic/achievements_logic.dart';
import '../domain/logic/stats_calculator.dart';
import '../domain/models/achievements_records.dart';
import '../state/leaflog_controller.dart';
import '../widgets/achievements_widgets.dart';
import '../widgets/animated_primitives.dart';
import 'achievements_form.dart';

/// Care streaks and unlockable achievements from the user's own history.
class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  bool _persisting = false;
  final Set<String> _announced = {};

  Future<void> _persistNewUnlocks(
    List<AchievementProgress> progress,
    Set<String> persisted,
  ) async {
    if (_persisting) return;
    final fresh = AchievementsLogic.newlyUnlocked(progress, persisted);
    if (fresh.isEmpty) return;
    _persisting = true;
    final repo = LeafLogScope.of(context).repository;
    await repo.recordAchievementUnlocks(
      fresh.map((p) => p.definition.key),
    );
    _persisting = false;
    if (!mounted) return;
    final toAnnounce = fresh
        .where((p) => !_announced.contains(p.definition.key))
        .toList();
    if (toAnnounce.isEmpty) return;
    _announced.addAll(toAnnounce.map((p) => p.definition.key));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          toAnnounce.length == 1
              ? 'Achievement unlocked: ${toAnnounce.first.definition.title}'
              : '${toAnnounce.length} achievements unlocked!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    final streaks =
        StatsCalculator.calculateStreaks(controller.logs, now: controller.now);
    return Scaffold(
      appBar: AppBar(title: const Text('Streaks & achievements')),
      body: StreamBuilder<List<AchievementUnlockRecord>>(
        stream: controller.repository.watchAchievementUnlocks(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load achievements.',
                  style: theme.textTheme.bodyLarge),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final unlocks = snapshot.data!;
          final progress = AchievementsLogic.evaluate(
            plants: controller.plants,
            logs: controller.logs,
            growthNotes: controller.growthNotes,
            now: controller.now,
            unlockedAtByKey: {
              for (final u in unlocks) u.key: u.unlockedAt,
            },
          );
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _persistNewUnlocks(
                progress,
                unlocks.map((u) => u.key).toSet(),
              );
            }
          });
          final next = AchievementsLogic.nextAchievement(progress);
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              FadeSlideEntrance(
                child: StreakHeaderCard(
                  currentStreak: streaks.currentStreakDays,
                  longestStreak: streaks.longestStreakDays,
                  unlocked: AchievementsLogic.unlockedCount(progress),
                  total: progress.length,
                ),
              ),
              if (controller.plants.isEmpty) ...[
                const SizedBox(height: 16),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 40),
                  child: Text(
                    'Achievements unlock as you add plants and log care. '
                    'Here is everything you can earn:',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
              if (next != null) ...[
                const SizedBox(height: 16),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 60),
                  child: Text(
                    'Closest next: ${next.definition.title} '
                    '(${next.remaining} ${next.definition.unitLabel} to go)',
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              for (var i = 0; i < progress.length; i++)
                FadeSlideEntrance(
                  delay: Duration(milliseconds: 30 * i),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AchievementTile(
                      progress: progress[i],
                      onTap: () => showAchievementDetailSheet(
                        context,
                        progress: progress[i],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
