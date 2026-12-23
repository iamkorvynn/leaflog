import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/achievements_repository.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  final now = DateTime(2026, 12, 24, 9);

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => now);
  });
  tearDown(() => db.close());

  test('starts empty', () async {
    expect(await repo.watchAchievementUnlocks().first, isEmpty);
    expect(await repo.unlockedAchievementKeys(), isEmpty);
  });

  test('recordAchievementUnlocks stamps clock and dedupes', () async {
    expect(await repo.recordAchievementUnlocks(['first_plant']), 1);
    expect(await repo.recordAchievementUnlocks(['first_plant']), 0);
    final unlocks = await repo.watchAchievementUnlocks().first;
    expect(unlocks.single.key, 'first_plant');
    expect(unlocks.single.unlockedAt, now);
  });

  test('records several keys at once', () async {
    expect(
      await repo.recordAchievementUnlocks(['a', 'b', 'a']),
      2,
    );
    expect(await repo.unlockedAchievementKeys(), {'a', 'b'});
  });

  test('clearAllData empties unlocks', () async {
    await repo.recordAchievementUnlocks(['first_plant']);
    await repo.clearAllData();
    expect(await repo.unlockedAchievementKeys(), isEmpty);
  });
}
