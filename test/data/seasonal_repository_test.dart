import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/seasonal_repository.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/seasonal_records.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  late DateTime currentTime;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    currentTime = DateTime(2026, 12, 26, 9, 0);
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => currentTime);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'defaults to northern hemisphere and returns no tasks when empty',
    () async {
      expect(await repo.getHemisphere(), Hemisphere.northern);
      expect(await repo.watchHemisphere().first, Hemisphere.northern);
      expect(await repo.upcomingTasks(), isEmpty);
    },
  );

  test(
    'setHemisphere persists preference and emits on watchHemisphere',
    () async {
      final emitted = <Hemisphere>[];
      final sub = repo.watchHemisphere().listen(emitted.add);
      await Future<void>.delayed(const Duration(milliseconds: 20));

      await repo.setHemisphere(Hemisphere.southern);
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(await repo.getHemisphere(), Hemisphere.southern);
      expect(emitted.last, Hemisphere.southern);

      await sub.cancel();
    },
  );

  test(
    'getHemisphere falls back to northern for unrecognized stored value',
    () async {
      final prefs = await repo.getSettings();
      await repo.saveSettings(prefs.copyWith(hemisphere: 'invalid'));

      expect(await repo.getHemisphere(), Hemisphere.northern);
    },
  );

  test('upcomingTasks returns sorted tasks honoring hemisphere, plantId, and daysAhead', () async {
    final monsteraId = await repo.createPlant(
      PlantDraft(
        name: 'Monstera',
        lightLevel: LightLevel.brightIndirect,
        waterIntervalDays: 7,
        fertilizeIntervalDays: 30,
        lastWateredAt: currentTime,
        lastFertilizedAt: currentTime,
      ),
    );
    final basilId = await repo.createPlant(
      PlantDraft(
        name: 'Basil',
        lightLevel: LightLevel.direct,
        waterIntervalDays: 3,
        lastWateredAt: currentTime,
      ),
    );
    await repo.createPlant(
      PlantDraft(
        name: 'Dormant Fern',
        lightLevel: LightLevel.low,
        waterIntervalDays: 5,
        lastWateredAt: currentTime,
        isArchived: true,
      ),
    );

    final all = await repo.upcomingTasks(daysAhead: 60);
    expect(all.map((t) => '${t.plantName}:${t.action.storageKey}').toList(), [
      'Basil:water',
      'Monstera:water',
      'Monstera:fertilize',
    ]);
    expect(all.every((t) => t.season == Season.winter), isTrue);

    await repo.setHemisphere(Hemisphere.southern);
    final southernTasks = await repo.upcomingTasks(daysAhead: 60);
    expect(southernTasks.every((t) => t.season == Season.summer), isTrue);

    final scoped = await repo.upcomingTasks(daysAhead: 60, plantId: monsteraId);
    expect(scoped.length, 2);
    expect(scoped.every((t) => t.plantId == monsteraId), isTrue);

    final shortWindow = await repo.upcomingTasks(
      daysAhead: 5,
      plantId: basilId,
    );
    expect(shortWindow.length, 1);
    expect(shortWindow.first.action, CareActionType.water);
  });

  test(
    'deleting a plant cascades so upcomingTasks no longer includes it',
    () async {
      final plantId = await repo.createPlant(
        PlantDraft(
          name: 'Ficus',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 6,
          lastWateredAt: currentTime,
        ),
      );

      expect((await repo.upcomingTasks()).length, 1);

      await repo.deletePlant(plantId);
      expect(await repo.upcomingTasks(), isEmpty);
    },
  );
}
