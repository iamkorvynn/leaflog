import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/achievements_logic.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';

PlantRecord _plant(int id, {String? room}) => PlantRecord(
      id: id,
      name: 'Plant $id',
      room: room,
      lightLevel: LightLevel.medium,
      waterIntervalDays: 7,
      createdAt: DateTime(2026, 12, 1),
      updatedAt: DateTime(2026, 12, 1),
    );

CareLogRecord _log(int id, DateTime at,
        {CareActionType action = CareActionType.water, bool skipped = false}) =>
    CareLogRecord(
      id: id,
      plantId: 1,
      actionType: action,
      performedAt: at,
      wasSkipped: skipped,
    );

void main() {
  final now = DateTime(2026, 12, 24, 9);

  test('catalog keys are unique and targets positive', () {
    final keys = AchievementsLogic.catalog.map((d) => d.key).toSet();
    expect(keys.length, AchievementsLogic.catalog.length);
    expect(AchievementsLogic.catalog.every((d) => d.target > 0), isTrue);
    expect(AchievementsLogic.definitionForKey('first_plant')?.title,
        'First sprout');
    expect(AchievementsLogic.definitionForKey('nope'), isNull);
  });

  test('empty data unlocks nothing', () {
    final progress = AchievementsLogic.evaluate(
      plants: const [],
      logs: const [],
      growthNotes: const [],
      now: now,
    );
    expect(AchievementsLogic.unlockedCount(progress), 0);
    expect(progress.every((p) => p.current == 0), isTrue);
  });

  test('first plant and watering unlock from real records', () {
    final progress = AchievementsLogic.evaluate(
      plants: [_plant(1, room: 'Kitchen')],
      logs: [_log(1, now)],
      growthNotes: const [],
      now: now,
    );
    final byKey = {for (final p in progress) p.definition.key: p};
    expect(byKey['first_plant']!.isUnlocked, isTrue);
    expect(byKey['first_watering']!.isUnlocked, isTrue);
    expect(byKey['five_plants']!.current, 1);
    expect(byKey['five_plants']!.remaining, 4);
  });

  test('skipped logs do not count toward action totals', () {
    final progress = AchievementsLogic.evaluate(
      plants: [_plant(1)],
      logs: [_log(1, now, skipped: true)],
      growthNotes: const [],
      now: now,
    );
    final byKey = {for (final p in progress) p.definition.key: p};
    expect(byKey['first_watering']!.current, 0);
    expect(byKey['ten_actions']!.current, 0);
  });

  test('streak achievements use longest streak', () {
    final logs = [
      _log(1, DateTime(2026, 12, 22)),
      _log(2, DateTime(2026, 12, 23)),
      _log(3, DateTime(2026, 12, 24)),
    ];
    final progress = AchievementsLogic.evaluate(
      plants: [_plant(1)],
      logs: logs,
      growthNotes: const [],
      now: now,
    );
    final byKey = {for (final p in progress) p.definition.key: p};
    expect(byKey['streak_3']!.isUnlocked, isTrue);
    expect(byKey['streak_7']!.current, 3);
  });

  test('rooms achievement counts distinct non-empty rooms', () {
    final progress = AchievementsLogic.evaluate(
      plants: [
        _plant(1, room: 'Kitchen'),
        _plant(2, room: 'kitchen'),
        _plant(3, room: 'Balcony'),
        _plant(4),
      ],
      logs: const [],
      growthNotes: const [],
      now: now,
    );
    final byKey = {for (final p in progress) p.definition.key: p};
    expect(byKey['rooms_3']!.current, 2);
  });

  test('newlyUnlocked excludes persisted keys', () {
    final progress = AchievementsLogic.evaluate(
      plants: [_plant(1)],
      logs: const [],
      growthNotes: const [],
      now: now,
    );
    final fresh = AchievementsLogic.newlyUnlocked(progress, const {});
    expect(fresh.map((p) => p.definition.key), ['first_plant']);
    expect(AchievementsLogic.newlyUnlocked(progress, {'first_plant'}),
        isEmpty);
  });

  test('nextAchievement picks closest incomplete', () {
    final progress = AchievementsLogic.evaluate(
      plants: [_plant(1), _plant(2), _plant(3), _plant(4)],
      logs: const [],
      growthNotes: const [],
      now: now,
    );
    expect(AchievementsLogic.nextAchievement(progress)?.definition.key,
        'five_plants');
  });
}
