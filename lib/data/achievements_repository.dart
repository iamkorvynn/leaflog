import 'package:drift/drift.dart';

import '../domain/models/achievements_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for persisted achievement unlocks.
extension AchievementsRepositoryExtension on LeafLogRepository {
  Stream<List<AchievementUnlockRecord>> watchAchievementUnlocks() {
    return (db.select(db.achievementUnlocks)
          ..orderBy([(t) => OrderingTerm.asc(t.unlockedAt)]))
        .watch()
        .map(
          (rows) => rows
              .map((r) => AchievementUnlockRecord(
                    key: r.achievementKey,
                    unlockedAt: r.unlockedAt,
                  ))
              .toList(),
        );
  }

  Future<Set<String>> unlockedAchievementKeys() async {
    final rows = await db.select(db.achievementUnlocks).get();
    return rows.map((r) => r.achievementKey).toSet();
  }

  /// Persists unlocks for [keys]; already-recorded keys keep their
  /// original timestamp. Returns how many were newly recorded.
  Future<int> recordAchievementUnlocks(Iterable<String> keys) async {
    final existing = await unlockedAchievementKeys();
    var added = 0;
    for (final key in keys.toSet()) {
      if (existing.contains(key)) continue;
      await db.into(db.achievementUnlocks).insert(
            AchievementUnlocksCompanion.insert(
              achievementKey: key,
              unlockedAt: repositoryNow(),
            ),
            mode: InsertMode.insertOrIgnore,
          );
      added++;
    }
    return added;
  }
}
