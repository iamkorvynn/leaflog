import '../models/achievements_records.dart';
import '../models/care_action.dart';
import '../models/plant_records.dart';
import 'stats_calculator.dart';

/// Achievement catalog and evaluation over the user's own records.
abstract final class AchievementsLogic {
  static const List<AchievementDefinition> catalog = [
    AchievementDefinition(
      key: 'first_plant',
      title: 'First sprout',
      description: 'Add your first plant.',
      target: 1,
      unitLabel: 'plants',
    ),
    AchievementDefinition(
      key: 'five_plants',
      title: 'Small shelf',
      description: 'Grow your collection to five plants.',
      target: 5,
      unitLabel: 'plants',
    ),
    AchievementDefinition(
      key: 'ten_plants',
      title: 'Indoor jungle',
      description: 'Grow your collection to ten plants.',
      target: 10,
      unitLabel: 'plants',
    ),
    AchievementDefinition(
      key: 'first_watering',
      title: 'First drink',
      description: 'Log your first watering.',
      target: 1,
      unitLabel: 'waterings',
    ),
    AchievementDefinition(
      key: 'ten_actions',
      title: 'Getting into rhythm',
      description: 'Complete ten care actions.',
      target: 10,
      unitLabel: 'care actions',
    ),
    AchievementDefinition(
      key: 'fifty_actions',
      title: 'Steady hands',
      description: 'Complete fifty care actions.',
      target: 50,
      unitLabel: 'care actions',
    ),
    AchievementDefinition(
      key: 'hundred_actions',
      title: 'Garden keeper',
      description: 'Complete one hundred care actions.',
      target: 100,
      unitLabel: 'care actions',
    ),
    AchievementDefinition(
      key: 'streak_3',
      title: 'Three-day streak',
      description: 'Care for a plant three days in a row.',
      target: 3,
      unitLabel: 'day streak',
    ),
    AchievementDefinition(
      key: 'streak_7',
      title: 'Week of care',
      description: 'Care for a plant seven days in a row.',
      target: 7,
      unitLabel: 'day streak',
    ),
    AchievementDefinition(
      key: 'streak_30',
      title: 'Month of care',
      description: 'Care for a plant thirty days in a row.',
      target: 30,
      unitLabel: 'day streak',
    ),
    AchievementDefinition(
      key: 'first_growth_note',
      title: 'First measurement',
      description: 'Record your first growth note.',
      target: 1,
      unitLabel: 'growth notes',
    ),
    AchievementDefinition(
      key: 'five_growth_notes',
      title: 'Growth journal',
      description: 'Record five growth notes.',
      target: 5,
      unitLabel: 'growth notes',
    ),
    AchievementDefinition(
      key: 'first_feed',
      title: 'First feeding',
      description: 'Log your first fertilizing.',
      target: 1,
      unitLabel: 'feedings',
    ),
    AchievementDefinition(
      key: 'rooms_3',
      title: 'Every corner green',
      description: 'Keep plants in three different rooms.',
      target: 3,
      unitLabel: 'rooms',
    ),
  ];

  static AchievementDefinition? definitionForKey(String key) {
    for (final d in catalog) {
      if (d.key == key) return d;
    }
    return null;
  }

  /// Evaluates every catalog achievement against current user data.
  static List<AchievementProgress> evaluate({
    required List<PlantRecord> plants,
    required List<CareLogRecord> logs,
    required List<GrowthNoteRecord> growthNotes,
    required DateTime now,
    Map<String, DateTime> unlockedAtByKey = const {},
  }) {
    final completed = logs.where((l) => !l.wasSkipped).toList();
    final streaks = StatsCalculator.calculateStreaks(logs, now: now);
    final rooms = plants
        .map((p) => p.room?.trim().toLowerCase())
        .whereType<String>()
        .where((r) => r.isNotEmpty)
        .toSet();
    int countAction(CareActionType action) =>
        completed.where((l) => l.actionType == action).length;

    final currentByKey = <String, int>{
      'first_plant': plants.length,
      'five_plants': plants.length,
      'ten_plants': plants.length,
      'first_watering': countAction(CareActionType.water),
      'ten_actions': completed.length,
      'fifty_actions': completed.length,
      'hundred_actions': completed.length,
      'streak_3': streaks.longestStreakDays,
      'streak_7': streaks.longestStreakDays,
      'streak_30': streaks.longestStreakDays,
      'first_growth_note': growthNotes.length,
      'five_growth_notes': growthNotes.length,
      'first_feed': countAction(CareActionType.fertilize),
      'rooms_3': rooms.length,
    };

    return [
      for (final definition in catalog)
        AchievementProgress(
          definition: definition,
          current: currentByKey[definition.key] ?? 0,
          unlockedAt: unlockedAtByKey[definition.key],
        ),
    ];
  }

  /// Unlocked achievements whose key is not yet persisted.
  static List<AchievementProgress> newlyUnlocked(
    List<AchievementProgress> progress,
    Set<String> persistedKeys,
  ) {
    return progress
        .where((p) => p.isUnlocked && !persistedKeys.contains(p.definition.key))
        .toList();
  }

  /// Closest incomplete achievement by percent, or null when all unlocked.
  static AchievementProgress? nextAchievement(
    List<AchievementProgress> progress,
  ) {
    final open = progress.where((p) => !p.isUnlocked).toList()
      ..sort((a, b) => b.percent.compareTo(a.percent));
    return open.isEmpty ? null : open.first;
  }

  static int unlockedCount(List<AchievementProgress> progress) =>
      progress.where((p) => p.isUnlocked).length;
}
