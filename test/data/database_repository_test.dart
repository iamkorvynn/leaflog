import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/app_preferences.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/units.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  late DateTime currentTime;

  setUp(() {
    currentTime = DateTime(2026, 12, 24, 9, 0);
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => currentTime);
  });

  tearDown(() async {
    await db.close();
  });

  group('Initial empty state', () {
    test('database starts with zero plants, schedules, logs, and growth notes', () async {
      expect(await repo.getAllPlants(), isEmpty);
      expect(await repo.watchSchedules().first, isEmpty);
      expect(await repo.watchLogs().first, isEmpty);
      expect(await repo.watchGrowthNotes().first, isEmpty);
    });

    test('default settings row exists with onboarding not completed', () async {
      final prefs = await repo.getSettings();
      expect(prefs.themeMode, AppThemeChoice.system);
      expect(prefs.unitSystem, UnitSystem.metric);
      expect(prefs.notificationsEnabled, isFalse);
      expect(prefs.onboardingCompleted, isFalse);
      expect(prefs.reminderHour, 9);
      expect(prefs.reminderMinute, 0);
    });
  });

  group('Plants CRUD & schedule sync', () {
    test('createPlant inserts plant and creates water + optional schedules', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Fern',
          species: 'Nephrolepis',
          room: 'Bathroom',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 4,
          fertilizeIntervalDays: 30,
          mistIntervalDays: 2,
          targetTempC: 21,
          targetHumidityPct: 65,
          notes: 'Likes shade',
        ),
      );

      final plant = await repo.getPlantById(id);
      expect(plant, isNotNull);
      expect(plant!.name, 'Fern');
      expect(plant.species, 'Nephrolepis');
      expect(plant.room, 'Bathroom');
      expect(plant.lightLevel, LightLevel.medium);

      final schedules = await repo.watchSchedules().first;
      expect(schedules.length, 3);
      expect(
        schedules.map((s) => s.actionType).toSet(),
        {CareActionType.water, CareActionType.fertilize, CareActionType.mist},
      );
    });

    test('updatePlant updates fields, toggles optional schedule, and recalculates due', () async {
      final id = await repo.createPlant(
        PlantDraft(
          name: 'Basil',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 3,
          fertilizeIntervalDays: 14,
          lastWateredAt: DateTime(2026, 12, 22),
        ),
      );

      await repo.updatePlant(
        id,
        PlantDraft(
          name: 'Sweet Basil',
          room: 'Kitchen',
          lightLevel: LightLevel.brightIndirect,
          waterIntervalDays: 5,
          fertilizeIntervalDays: null,
          pruneIntervalDays: 21,
          lastWateredAt: DateTime(2026, 12, 22),
        ),
      );

      final updated = await repo.getPlantById(id);
      expect(updated!.name, 'Sweet Basil');
      expect(updated.room, 'Kitchen');
      expect(updated.waterIntervalDays, 5);

      final schedules = await repo.watchSchedules().first;
      final water = schedules.firstWhere((s) => s.actionType == CareActionType.water);
      final fert = schedules.firstWhere((s) => s.actionType == CareActionType.fertilize);
      final prune = schedules.firstWhere((s) => s.actionType == CareActionType.prune);

      expect(water.intervalDays, 5);
      expect(water.nextDueAt, DateTime(2026, 12, 27));
      expect(fert.isEnabled, isFalse);
      expect(prune.isEnabled, isTrue);
    });

    test('blank optional strings normalize to null', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Ivy',
          species: '   ',
          room: '',
          notes: '  ',
          lightLevel: LightLevel.low,
          waterIntervalDays: 7,
        ),
      );
      final plant = await repo.getPlantById(id);
      expect(plant!.species, isNull);
      expect(plant.room, isNull);
      expect(plant.notes, isNull);
    });

    test('setPlantArchived toggles archived state', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Cactus',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 14,
        ),
      );
      await repo.setPlantArchived(id, archived: true);
      expect((await repo.getPlantById(id))!.isArchived, isTrue);

      await repo.setPlantArchived(id, archived: false);
      expect((await repo.getPlantById(id))!.isArchived, isFalse);
    });

    test('deletePlant cascades to schedules, logs, and growth notes', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Mint',
          lightLevel: LightLevel.brightIndirect,
          waterIntervalDays: 3,
        ),
      );
      await repo.logCareAction(plantId: id, action: CareActionType.water);
      await repo.addGrowthNote(
        plantId: id,
        recordedAt: currentTime,
        heightCm: 14.5,
      );

      await repo.deletePlant(id);

      expect(await repo.getPlantById(id), isNull);
      expect(await repo.watchSchedules().first, isEmpty);
      expect(await repo.watchLogs().first, isEmpty);
      expect(await repo.watchGrowthNotes().first, isEmpty);
    });

    test('snapshotSinglePlant and restorePlantSnapshot undo delete completely', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Rosemary',
          room: 'Balcony',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 6,
        ),
      );
      await repo.logCareAction(plantId: id, action: CareActionType.water);
      await repo.addGrowthNote(
        plantId: id,
        recordedAt: currentTime,
        leafCount: 12,
      );

      final snap = await repo.snapshotSinglePlant(id);
      expect(snap, isNotNull);
      await repo.deletePlant(id);
      expect(await repo.getAllPlants(), isEmpty);

      await repo.restorePlantSnapshot(snap!);
      expect((await repo.getPlantById(id))!.name, 'Rosemary');
      expect((await repo.watchSchedules().first).length, 1);
      expect((await repo.watchLogs().first).length, 1);
      expect((await repo.watchGrowthNotes().first).length, 1);
    });
  });

  group('Care actions, undo, skip, and snooze', () {
    test('logCareAction advances schedule, sets lastWateredAt, and deleteCareLog rolls back', () async {
      final initialLast = DateTime(2026, 12, 17);
      final id = await repo.createPlant(
        PlantDraft(
          name: 'Pothos',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 7,
          lastWateredAt: initialLast,
        ),
      );

      final logId = await repo.logCareAction(
        plantId: id,
        action: CareActionType.water,
        notes: 'Deep soak',
      );

      final afterLogPlant = await repo.getPlantById(id);
      expect(afterLogPlant!.lastWateredAt, currentTime);
      final afterLogSchedule = (await repo.watchSchedules().first).single;
      expect(afterLogSchedule.nextDueAt, DateTime(2026, 12, 31));
      expect(afterLogSchedule.snoozedUntil, isNull);

      await repo.deleteCareLog(logId, restoreSchedule: true);

      final rolledPlant = await repo.getPlantById(id);
      expect(rolledPlant!.lastWateredAt, initialLast);
      final rolledSchedule = (await repo.watchSchedules().first).single;
      expect(rolledSchedule.nextDueAt, DateTime(2026, 12, 24));
      expect(await repo.watchLogs().first, isEmpty);
    });

    test('deleteCareLog with restoreSchedule false preserves updated schedule', () async {
      final id = await repo.createPlant(
        PlantDraft(
          name: 'Jade',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 10,
          lastWateredAt: DateTime(2026, 12, 14),
        ),
      );
      final logId = await repo.logCareAction(
        plantId: id,
        action: CareActionType.water,
      );

      await repo.deleteCareLog(logId, restoreSchedule: false);

      final schedule = (await repo.watchSchedules().first).single;
      expect(schedule.nextDueAt, DateTime(2027, 1, 3));
      expect(await repo.watchLogs().first, isEmpty);
    });

    test('skipCareAction advances schedule without changing lastWateredAt', () async {
      final initialLast = DateTime(2026, 12, 17);
      final id = await repo.createPlant(
        PlantDraft(
          name: 'Aloe',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 7,
          lastWateredAt: initialLast,
        ),
      );

      final logId = await repo.skipCareAction(
        plantId: id,
        action: CareActionType.water,
        notes: 'Soil still moist',
      );

      final plant = await repo.getPlantById(id);
      expect(plant!.lastWateredAt, initialLast);
      final schedule = (await repo.watchSchedules().first).single;
      expect(schedule.nextDueAt, DateTime(2026, 12, 31));
      final log = (await repo.watchLogs().first).single;
      expect(log.wasSkipped, isTrue);

      await repo.deleteCareLog(logId, restoreSchedule: true);
      final restored = (await repo.watchSchedules().first).single;
      expect(restored.nextDueAt, DateTime(2026, 12, 24));
    });

    test('snoozeSchedule and clearSnooze update snoozedUntil', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Thyme',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 5,
        ),
      );
      final schedule = (await repo.watchSchedules().first).single;
      expect(schedule.plantId, id);

      await repo.snoozeSchedule(scheduleId: schedule.id, days: 3);
      expect(
        (await repo.watchSchedules().first).single.snoozedUntil,
        DateTime(2026, 12, 27),
      );

      await repo.clearSnooze(schedule.id);
      expect((await repo.watchSchedules().first).single.snoozedUntil, isNull);
    });
  });

  group('Growth notes, settings, export/import & wipe', () {
    test('growth notes add, sort descending, and delete', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Ficus',
          lightLevel: LightLevel.brightIndirect,
          waterIntervalDays: 7,
        ),
      );
      final n1 = await repo.addGrowthNote(
        plantId: id,
        recordedAt: DateTime(2026, 12, 1),
        heightCm: 30,
      );
      await repo.addGrowthNote(
        plantId: id,
        recordedAt: DateTime(2026, 12, 20),
        heightCm: 33.5,
        leafCount: 18,
      );

      final list = await repo.watchGrowthNotes().first;
      expect(list.length, 2);
      expect(list.first.heightCm, 33.5);

      await repo.deleteGrowthNote(n1);
      expect((await repo.watchGrowthNotes().first).length, 1);
    });

    test('settings save and persist across reads', () async {
      const next = UserPreferences(
        themeMode: AppThemeChoice.dark,
        unitSystem: UnitSystem.imperial,
        notificationsEnabled: true,
        reminderHour: 7,
        reminderMinute: 45,
        onboardingCompleted: true,
        defaultGreetingName: 'Kai',
      );
      await repo.saveSettings(next);

      final loaded = await repo.getSettings();
      expect(loaded.themeMode, AppThemeChoice.dark);
      expect(loaded.unitSystem, UnitSystem.imperial);
      expect(loaded.notificationsEnabled, isTrue);
      expect(loaded.reminderHour, 7);
      expect(loaded.reminderMinute, 45);
      expect(loaded.onboardingCompleted, isTrue);
      expect(loaded.defaultGreetingName, 'Kai');
    });

    test('exportBackupJson and importBackupJson round-trip full database', () async {
      final id = await repo.createPlant(
        const PlantDraft(
          name: 'Monstera',
          species: 'Monstera deliciosa',
          room: 'Studio',
          lightLevel: LightLevel.brightIndirect,
          waterIntervalDays: 7,
          fertilizeIntervalDays: 30,
          targetTempC: 22,
          targetHumidityPct: 60,
        ),
      );
      await repo.logCareAction(plantId: id, action: CareActionType.water);
      await repo.addGrowthNote(
        plantId: id,
        recordedAt: currentTime,
        heightCm: 45,
        leafCount: 9,
      );
      await repo.saveSettings(
        const UserPreferences(
          themeMode: AppThemeChoice.dark,
          unitSystem: UnitSystem.imperial,
          onboardingCompleted: true,
        ),
      );

      final json = await repo.exportBackupJson();
      await repo.clearAllData(resetSettings: true);
      expect(await repo.getAllPlants(), isEmpty);
      expect((await repo.getSettings()).themeMode, AppThemeChoice.system);

      final imported = await repo.importBackupJson(json);
      expect(imported.isValid, isTrue, reason: imported.errors.join(', '));
      expect((await repo.getAllPlants()).single.name, 'Monstera');
      expect((await repo.watchSchedules().first).length, 2);
      expect((await repo.watchLogs().first).length, 1);
      expect((await repo.watchGrowthNotes().first).length, 1);
      expect((await repo.getSettings()).themeMode, AppThemeChoice.dark);
      expect((await repo.getSettings()).unitSystem, UnitSystem.imperial);
    });

    test('importBackupJson rejects invalid JSON without wiping existing data', () async {
      await repo.createPlant(
        const PlantDraft(
          name: 'Sage',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 5,
        ),
      );

      final res = await repo.importBackupJson('{"app": "LeafLog", "schemaVersion": 99}');
      expect(res.isValid, isFalse);
      expect((await repo.getAllPlants()).single.name, 'Sage');
    });

    test('clearAllData removes user data while optionally keeping settings', () async {
      await repo.saveSettings(
        const UserPreferences(
          themeMode: AppThemeChoice.dark,
          onboardingCompleted: true,
        ),
      );
      await repo.createPlant(
        const PlantDraft(
          name: 'Lavender',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 8,
        ),
      );

      await repo.clearAllData(resetSettings: false);
      expect(await repo.getAllPlants(), isEmpty);
      expect((await repo.getSettings()).themeMode, AppThemeChoice.dark);
    });
  });
}
