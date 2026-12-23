import 'package:drift/drift.dart';

import '../domain/logic/backup_serializer.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/care_action.dart';
import '../domain/models/light_level.dart';
import '../domain/models/plant_records.dart';
import '../domain/models/units.dart';
import 'leaflog_database.dart';

/// Input payload for creating or updating a plant record and its schedules.
class PlantDraft {
  const PlantDraft({
    required this.name,
    this.species,
    this.room,
    required this.lightLevel,
    required this.waterIntervalDays,
    this.fertilizeIntervalDays,
    this.pruneIntervalDays,
    this.mistIntervalDays,
    this.targetTempC,
    this.targetHumidityPct,
    this.photoPath,
    this.notes,
    this.lastWateredAt,
    this.lastFertilizedAt,
    this.lastPrunedAt,
    this.lastMistedAt,
    this.isArchived = false,
  });

  final String name;
  final String? species;
  final String? room;
  final LightLevel lightLevel;
  final int waterIntervalDays;
  final int? fertilizeIntervalDays;
  final int? pruneIntervalDays;
  final int? mistIntervalDays;
  final double? targetTempC;
  final int? targetHumidityPct;
  final String? photoPath;
  final String? notes;
  final DateTime? lastWateredAt;
  final DateTime? lastFertilizedAt;
  final DateTime? lastPrunedAt;
  final DateTime? lastMistedAt;
  final bool isArchived;
}

/// Persisted user settings snapshot.
class UserPreferences {
  const UserPreferences({
    this.themeMode = AppThemeChoice.system,
    this.unitSystem = UnitSystem.metric,
    this.notificationsEnabled = false,
    this.reminderHour = 9,
    this.reminderMinute = 0,
    this.onboardingCompleted = false,
    this.defaultGreetingName,
    this.quietHoursEnabled = false,
    this.quietStartHour = 22,
    this.quietStartMinute = 0,
    this.quietEndHour = 7,
    this.quietEndMinute = 0,
    this.digestEnabled = false,
    this.hemisphere = 'northern',
  });

  final AppThemeChoice themeMode;
  final UnitSystem unitSystem;
  final bool notificationsEnabled;
  final int reminderHour;
  final int reminderMinute;
  final bool onboardingCompleted;
  final String? defaultGreetingName;
  final bool quietHoursEnabled;
  final int quietStartHour;
  final int quietStartMinute;
  final int quietEndHour;
  final int quietEndMinute;
  final bool digestEnabled;
  final String hemisphere;

  UserPreferences copyWith({
    AppThemeChoice? themeMode,
    UnitSystem? unitSystem,
    bool? notificationsEnabled,
    int? reminderHour,
    int? reminderMinute,
    bool? onboardingCompleted,
    String? defaultGreetingName,
    bool clearGreetingName = false,
    bool? quietHoursEnabled,
    int? quietStartHour,
    int? quietStartMinute,
    int? quietEndHour,
    int? quietEndMinute,
    bool? digestEnabled,
    String? hemisphere,
  }) {
    return UserPreferences(
      themeMode: themeMode ?? this.themeMode,
      unitSystem: unitSystem ?? this.unitSystem,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      defaultGreetingName: clearGreetingName
          ? null
          : (defaultGreetingName ?? this.defaultGreetingName),
      quietHoursEnabled: quietHoursEnabled ?? this.quietHoursEnabled,
      quietStartHour: quietStartHour ?? this.quietStartHour,
      quietStartMinute: quietStartMinute ?? this.quietStartMinute,
      quietEndHour: quietEndHour ?? this.quietEndHour,
      quietEndMinute: quietEndMinute ?? this.quietEndMinute,
      digestEnabled: digestEnabled ?? this.digestEnabled,
      hemisphere: hemisphere ?? this.hemisphere,
    );
  }
}

/// High-level repository wrapping [LeafLogDatabase] with transactional care
/// operations, undo restoration, backup export/import, and reactive streams.
class LeafLogRepository {
  LeafLogRepository(this.db, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final LeafLogDatabase db;
  final DateTime Function() _clock;

  DateTime get _now => _clock();

  /// Returns the current timestamp from the repository's injected clock.
  ///
  /// Exposed publicly so repository extensions defined in separate files can
  /// share deterministic clock behavior in production and tests.
  DateTime repositoryNow() => _now;

  /// Trims [value] and returns `null` when it is null or whitespace-only.
  ///
  /// Exposed publicly so repository extensions defined in separate files can
  /// normalize optional text fields consistently without duplicating helpers.
  String? nullIfBlank(String? value) => _nullIfBlank(value);

  // ---------------------------------------------------------------------------
  // Reactive streams
  // ---------------------------------------------------------------------------

  Stream<List<PlantRecord>> watchPlants() =>
      (db.select(db.plants)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(_mapPlant).toList());

  Stream<List<CareScheduleRecord>> watchSchedules() =>
      db.select(db.careSchedules).watch().map(
            (rows) => rows.map(_mapSchedule).toList(),
          );

  Stream<List<CareLogRecord>> watchLogs() => (db.select(db.careLogs)
        ..orderBy([(t) => OrderingTerm.desc(t.performedAt)]))
      .watch()
      .map((rows) => rows.map(_mapLog).toList());

  Stream<List<GrowthNoteRecord>> watchGrowthNotes() =>
      (db.select(db.growthNotes)
            ..orderBy([(t) => OrderingTerm.desc(t.recordedAt)]))
          .watch()
          .map((rows) => rows.map(_mapGrowthNote).toList());

  Stream<UserPreferences> watchSettings() =>
      (db.select(db.appSettings)..where((t) => t.id.equals(1)))
          .watchSingleOrNull()
          .map((row) => row == null ? const UserPreferences() : _mapSettings(row));

  // ---------------------------------------------------------------------------
  // Plants CRUD
  // ---------------------------------------------------------------------------

  Future<List<PlantRecord>> getAllPlants() async {
    final rows = await db.select(db.plants).get();
    return rows.map(_mapPlant).toList();
  }

  Future<PlantRecord?> getPlantById(int id) async {
    final row = await (db.select(db.plants)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _mapPlant(row);
  }

  Future<int> createPlant(PlantDraft draft) async {
    final now = _now;
    return db.transaction(() async {
      final plantId = await db.into(db.plants).insert(
            PlantsCompanion.insert(
              name: draft.name.trim(),
              species: Value(_nullIfBlank(draft.species)),
              room: Value(_nullIfBlank(draft.room)),
              lightLevel: draft.lightLevel.storageKey,
              waterIntervalDays: draft.waterIntervalDays,
              fertilizeIntervalDays: Value(draft.fertilizeIntervalDays),
              pruneIntervalDays: Value(draft.pruneIntervalDays),
              mistIntervalDays: Value(draft.mistIntervalDays),
              targetTempC: Value(draft.targetTempC),
              targetHumidityPct: Value(draft.targetHumidityPct),
              photoPath: Value(_nullIfBlank(draft.photoPath)),
              notes: Value(_nullIfBlank(draft.notes)),
              lastWateredAt: Value(draft.lastWateredAt),
              lastFertilizedAt: Value(draft.lastFertilizedAt),
              lastPrunedAt: Value(draft.lastPrunedAt),
              lastMistedAt: Value(draft.lastMistedAt),
              isArchived: Value(draft.isArchived),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.water,
        intervalDays: draft.waterIntervalDays,
        lastCompletedAt: draft.lastWateredAt,
        fallbackStart: now,
      );
      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.fertilize,
        intervalDays: draft.fertilizeIntervalDays,
        lastCompletedAt: draft.lastFertilizedAt,
        fallbackStart: now,
      );
      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.prune,
        intervalDays: draft.pruneIntervalDays,
        lastCompletedAt: draft.lastPrunedAt,
        fallbackStart: now,
      );
      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.mist,
        intervalDays: draft.mistIntervalDays,
        lastCompletedAt: draft.lastMistedAt,
        fallbackStart: now,
      );

      return plantId;
    });
  }

  Future<void> updatePlant(int plantId, PlantDraft draft) async {
    final now = _now;
    await db.transaction(() async {
      await (db.update(db.plants)..where((t) => t.id.equals(plantId))).write(
        PlantsCompanion(
          name: Value(draft.name.trim()),
          species: Value(_nullIfBlank(draft.species)),
          room: Value(_nullIfBlank(draft.room)),
          lightLevel: Value(draft.lightLevel.storageKey),
          waterIntervalDays: Value(draft.waterIntervalDays),
          fertilizeIntervalDays: Value(draft.fertilizeIntervalDays),
          pruneIntervalDays: Value(draft.pruneIntervalDays),
          mistIntervalDays: Value(draft.mistIntervalDays),
          targetTempC: Value(draft.targetTempC),
          targetHumidityPct: Value(draft.targetHumidityPct),
          photoPath: Value(_nullIfBlank(draft.photoPath)),
          notes: Value(_nullIfBlank(draft.notes)),
          lastWateredAt: Value(draft.lastWateredAt),
          lastFertilizedAt: Value(draft.lastFertilizedAt),
          lastPrunedAt: Value(draft.lastPrunedAt),
          lastMistedAt: Value(draft.lastMistedAt),
          isArchived: Value(draft.isArchived),
          updatedAt: Value(now),
        ),
      );

      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.water,
        intervalDays: draft.waterIntervalDays,
        lastCompletedAt: draft.lastWateredAt,
        fallbackStart: now,
      );
      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.fertilize,
        intervalDays: draft.fertilizeIntervalDays,
        lastCompletedAt: draft.lastFertilizedAt,
        fallbackStart: now,
      );
      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.prune,
        intervalDays: draft.pruneIntervalDays,
        lastCompletedAt: draft.lastPrunedAt,
        fallbackStart: now,
      );
      await _syncScheduleForAction(
        plantId: plantId,
        action: CareActionType.mist,
        intervalDays: draft.mistIntervalDays,
        lastCompletedAt: draft.lastMistedAt,
        fallbackStart: now,
      );
    });
  }

  Future<void> setPlantArchived(int plantId, {required bool archived}) async {
    await (db.update(db.plants)..where((t) => t.id.equals(plantId))).write(
      PlantsCompanion(
        isArchived: Value(archived),
        updatedAt: Value(_now),
      ),
    );
  }

  /// Deletes a plant and cascades to schedules, logs, and growth notes.
  Future<void> deletePlant(int plantId) async {
    await (db.delete(db.plants)..where((t) => t.id.equals(plantId))).go();
  }

  /// Snapshots a plant with all child records so a delete can be undone cleanly.
  Future<LeafLogBackup?> snapshotSinglePlant(int plantId) async {
    final plant = await getPlantById(plantId);
    if (plant == null) return null;
    final schedules = await (db.select(db.careSchedules)
          ..where((t) => t.plantId.equals(plantId)))
        .get();
    final logs = await (db.select(db.careLogs)
          ..where((t) => t.plantId.equals(plantId)))
        .get();
    final growth = await (db.select(db.growthNotes)
          ..where((t) => t.plantId.equals(plantId)))
        .get();
    final prefs = await getSettings();

    return LeafLogBackup(
      schemaVersion: kLeafLogBackupSchemaVersion,
      exportedAt: _now,
      plants: [plant],
      schedules: schedules.map(_mapSchedule).toList(),
      logs: logs.map(_mapLog).toList(),
      growthNotes: growth.map(_mapGrowthNote).toList(),
      settings: _prefsToBackup(prefs),
    );
  }

  /// Restores a previously snapshotted single plant (for delete Undo).
  Future<void> restorePlantSnapshot(LeafLogBackup snapshot) async {
    await db.transaction(() async {
      for (final p in snapshot.plants) {
        await db.into(db.plants).insert(
              _plantToCompanion(p),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final s in snapshot.schedules) {
        await db.into(db.careSchedules).insert(
              _scheduleToCompanion(s),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final l in snapshot.logs) {
        await db.into(db.careLogs).insert(
              _logToCompanion(l),
              mode: InsertMode.insertOrReplace,
            );
      }
      for (final n in snapshot.growthNotes) {
        await db.into(db.growthNotes).insert(
              _growthToCompanion(n),
              mode: InsertMode.insertOrReplace,
            );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Care logging, snooze, skip & undo
  // ---------------------------------------------------------------------------

  /// Records a completed care action, updates the plant's last-care date,
  /// advances the schedule (if present), and returns the created log ID for Undo.
  Future<int> logCareAction({
    required int plantId,
    required CareActionType action,
    DateTime? performedAt,
    String? notes,
  }) async {
    final timestamp = performedAt ?? _now;
    return db.transaction(() async {
      final scheduleRow = await (db.select(db.careSchedules)
            ..where(
              (t) =>
                  t.plantId.equals(plantId) &
                  t.actionType.equals(action.storageKey),
            ))
          .getSingleOrNull();

      DateTime? prevDue;
      DateTime? prevLast;

      if (scheduleRow != null) {
        final schedule = _mapSchedule(scheduleRow);
        final advanced = ScheduleCalculator.advanceAfterCompletion(
          schedule,
          performedAt: timestamp,
        );
        prevDue = advanced.previousDueAt;
        prevLast = advanced.previousLastCompletedAt;

        await (db.update(db.careSchedules)
              ..where((t) => t.id.equals(scheduleRow.id)))
            .write(
          CareSchedulesCompanion(
            lastCompletedAt: Value(advanced.lastCompletedAt),
            nextDueAt: Value(advanced.nextDueAt),
            snoozedUntil: const Value(null),
          ),
        );
      }

      await _updatePlantLastCare(plantId, action, timestamp);

      return db.into(db.careLogs).insert(
            CareLogsCompanion.insert(
              plantId: plantId,
              actionType: action.storageKey,
              performedAt: timestamp,
              notes: Value(_nullIfBlank(notes)),
              wasSkipped: const Value(false),
              previousDueAt: Value(prevDue),
              previousLastCompletedAt: Value(prevLast),
            ),
          );
    });
  }

  /// Skips the current due occurrence, advancing the schedule without changing
  /// the plant's lastCompletedAt date. Returns log ID for Undo.
  Future<int> skipCareAction({
    required int plantId,
    required CareActionType action,
    DateTime? skippedAt,
    String? notes,
  }) async {
    final timestamp = skippedAt ?? _now;
    return db.transaction(() async {
      final scheduleRow = await (db.select(db.careSchedules)
            ..where(
              (t) =>
                  t.plantId.equals(plantId) &
                  t.actionType.equals(action.storageKey),
            ))
          .getSingleOrNull();

      DateTime? prevDue;
      DateTime? prevLast;

      if (scheduleRow != null) {
        final schedule = _mapSchedule(scheduleRow);
        final advanced = ScheduleCalculator.advanceAfterSkip(
          schedule,
          skippedAt: timestamp,
        );
        prevDue = advanced.previousDueAt;
        prevLast = advanced.previousLastCompletedAt;

        await (db.update(db.careSchedules)
              ..where((t) => t.id.equals(scheduleRow.id)))
            .write(
          CareSchedulesCompanion(
            nextDueAt: Value(advanced.nextDueAt),
            snoozedUntil: const Value(null),
          ),
        );
      }

      return db.into(db.careLogs).insert(
            CareLogsCompanion.insert(
              plantId: plantId,
              actionType: action.storageKey,
              performedAt: timestamp,
              notes: Value(_nullIfBlank(notes)),
              wasSkipped: const Value(true),
              previousDueAt: Value(prevDue),
              previousLastCompletedAt: Value(prevLast),
            ),
          );
    });
  }

  /// Snoozes a schedule by [days] days from today.
  Future<void> snoozeSchedule({
    required int scheduleId,
    required int days,
  }) async {
    final until = ScheduleCalculator.computeSnoozeUntil(now: _now, days: days);
    await (db.update(db.careSchedules)
          ..where((t) => t.id.equals(scheduleId)))
        .write(CareSchedulesCompanion(snoozedUntil: Value(until)));
  }

  /// Clears any active snooze on a schedule.
  Future<void> clearSnooze(int scheduleId) async {
    await (db.update(db.careSchedules)
          ..where((t) => t.id.equals(scheduleId)))
        .write(const CareSchedulesCompanion(snoozedUntil: Value(null)));
  }

  /// Deletes a care log entry and, when [restoreSchedule] is true and snapshot
  /// metadata exists, rolls back the schedule and plant's last-care date.
  Future<void> deleteCareLog(int logId, {bool restoreSchedule = true}) async {
    await db.transaction(() async {
      final logRow = await (db.select(db.careLogs)
            ..where((t) => t.id.equals(logId)))
          .getSingleOrNull();
      if (logRow == null) return;

      await (db.delete(db.careLogs)..where((t) => t.id.equals(logId))).go();

      if (!restoreSchedule) return;

      final action = CareActionType.tryParse(logRow.actionType);
      if (action == null) return;

      final scheduleRow = await (db.select(db.careSchedules)
            ..where(
              (t) =>
                  t.plantId.equals(logRow.plantId) &
                  t.actionType.equals(logRow.actionType),
            ))
          .getSingleOrNull();

      if (scheduleRow != null && logRow.previousDueAt != null) {
        await (db.update(db.careSchedules)
              ..where((t) => t.id.equals(scheduleRow.id)))
            .write(
          CareSchedulesCompanion(
            nextDueAt: Value(logRow.previousDueAt!),
            lastCompletedAt: Value(logRow.previousLastCompletedAt),
            snoozedUntil: const Value(null),
          ),
        );
      }

      if (!logRow.wasSkipped) {
        await _updatePlantLastCare(
          logRow.plantId,
          action,
          logRow.previousLastCompletedAt,
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Growth notes & measurements
  // ---------------------------------------------------------------------------

  Future<int> addGrowthNote({
    required int plantId,
    required DateTime recordedAt,
    double? heightCm,
    int? leafCount,
    String? note,
  }) async {
    return db.into(db.growthNotes).insert(
          GrowthNotesCompanion.insert(
            plantId: plantId,
            recordedAt: recordedAt,
            heightCm: Value(heightCm),
            leafCount: Value(leafCount),
            note: Value(_nullIfBlank(note)),
          ),
        );
  }

  Future<void> deleteGrowthNote(int noteId) async {
    await (db.delete(db.growthNotes)..where((t) => t.id.equals(noteId))).go();
  }

  // ---------------------------------------------------------------------------
  // Settings
  // ---------------------------------------------------------------------------

  Future<UserPreferences> getSettings() async {
    final row = await (db.select(db.appSettings)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    return row == null ? const UserPreferences() : _mapSettings(row);
  }

  Future<void> saveSettings(UserPreferences prefs) async {
    await db.into(db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            id: const Value(1),
            themeMode: Value(prefs.themeMode.storageKey),
            unitSystem: Value(prefs.unitSystem.storageKey),
            notificationsEnabled: Value(prefs.notificationsEnabled),
            reminderHour: Value(prefs.reminderHour),
            reminderMinute: Value(prefs.reminderMinute),
            onboardingCompleted: Value(prefs.onboardingCompleted),
            defaultGreetingName: Value(_nullIfBlank(prefs.defaultGreetingName)),
            quietHoursEnabled: Value(prefs.quietHoursEnabled),
            quietStartHour: Value(prefs.quietStartHour),
            quietStartMinute: Value(prefs.quietStartMinute),
            quietEndHour: Value(prefs.quietEndHour),
            quietEndMinute: Value(prefs.quietEndMinute),
            digestEnabled: Value(prefs.digestEnabled),
            hemisphere: Value(prefs.hemisphere),
          ),
        );
  }

  // ---------------------------------------------------------------------------
  // Backup export / import / wipe
  // ---------------------------------------------------------------------------

  Future<LeafLogBackup> buildBackup() async {
    final plants = await db.select(db.plants).get();
    final schedules = await db.select(db.careSchedules).get();
    final logs = await db.select(db.careLogs).get();
    final growth = await db.select(db.growthNotes).get();
    final prefs = await getSettings();

    return LeafLogBackup(
      schemaVersion: kLeafLogBackupSchemaVersion,
      exportedAt: _now,
      plants: plants.map(_mapPlant).toList(),
      schedules: schedules.map(_mapSchedule).toList(),
      logs: logs.map(_mapLog).toList(),
      growthNotes: growth.map(_mapGrowthNote).toList(),
      settings: _prefsToBackup(prefs),
    );
  }

  Future<String> exportBackupJson({bool pretty = true}) async {
    final backup = await buildBackup();
    return BackupSerializer.encode(backup, pretty: pretty);
  }

  /// Validates and atomically replaces all local data with the backup contents.
  Future<BackupValidationResult> importBackupJson(String jsonString) async {
    final result = BackupSerializer.decodeAndValidate(jsonString);
    if (!result.isValid || result.backup == null) return result;

    final backup = result.backup!;
    await db.transaction(() async {
      // Preserve schema v2 preference columns that backup v1 does not include.
      final existingSettings = await getSettings();

      await _deleteAllUserData();

      for (final p in backup.plants) {
        await db.into(db.plants).insert(_plantToCompanion(p));
      }
      for (final s in backup.schedules) {
        await db.into(db.careSchedules).insert(_scheduleToCompanion(s));
      }
      for (final l in backup.logs) {
        await db.into(db.careLogs).insert(_logToCompanion(l));
      }
      for (final n in backup.growthNotes) {
        await db.into(db.growthNotes).insert(_growthToCompanion(n));
      }

      await db.into(db.appSettings).insertOnConflictUpdate(
            AppSettingsCompanion(
              id: const Value(1),
              themeMode: Value(backup.settings.themeMode.storageKey),
              unitSystem: Value(backup.settings.unitSystem.storageKey),
              notificationsEnabled: Value(backup.settings.notificationsEnabled),
              reminderHour: Value(backup.settings.reminderHour),
              reminderMinute: Value(backup.settings.reminderMinute),
              onboardingCompleted: Value(backup.settings.onboardingCompleted),
              defaultGreetingName: Value(backup.settings.defaultGreetingName),
              quietHoursEnabled: Value(existingSettings.quietHoursEnabled),
              quietStartHour: Value(existingSettings.quietStartHour),
              quietStartMinute: Value(existingSettings.quietStartMinute),
              quietEndHour: Value(existingSettings.quietEndHour),
              quietEndMinute: Value(existingSettings.quietEndMinute),
              digestEnabled: Value(existingSettings.digestEnabled),
              hemisphere: Value(existingSettings.hemisphere),
            ),
          );
    });

    return result;
  }

  /// Deletes all user plants, schedules, logs, growth notes, and garden data.
  Future<void> clearAllData({bool resetSettings = false}) async {
    await db.transaction(() async {
      await _deleteAllUserData();
      if (resetSettings) {
        await db.into(db.appSettings).insertOnConflictUpdate(
              const AppSettingsCompanion(
                id: Value(1),
                themeMode: Value('system'),
                unitSystem: Value('metric'),
                notificationsEnabled: Value(false),
                reminderHour: Value(9),
                reminderMinute: Value(0),
                onboardingCompleted: Value(false),
                defaultGreetingName: Value(null),
                quietHoursEnabled: Value(false),
                quietStartHour: Value(22),
                quietStartMinute: Value(0),
                quietEndHour: Value(7),
                quietEndMinute: Value(0),
                digestEnabled: Value(false),
                hemisphere: Value('northern'),
              ),
            );
      }
    });
  }

  Future<void> _deleteAllUserData() async {
    await db.delete(db.pestTreatments).go();
    await db.delete(db.pestIncidents).go();
    await db.delete(db.healthSnapshots).go();
    await db.delete(db.fertilizerLogs).go();
    await db.delete(db.lightLogs).go();
    await db.delete(db.plantTags).go();
    await db.delete(db.plantPhotos).go();
    await db.delete(db.propagations).go();
    await db.delete(db.weatherEntries).go();
    await db.delete(db.wishlistItems).go();
    await db.delete(db.achievementUnlocks).go();
    await db.delete(db.savedFilters).go();
    await db.delete(db.growthNotes).go();
    await db.delete(db.careLogs).go();
    await db.delete(db.careSchedules).go();
    await db.delete(db.plants).go();
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  Future<void> _syncScheduleForAction({
    required int plantId,
    required CareActionType action,
    required int? intervalDays,
    required DateTime? lastCompletedAt,
    required DateTime fallbackStart,
  }) async {
    final existing = await (db.select(db.careSchedules)
          ..where(
            (t) =>
                t.plantId.equals(plantId) &
                t.actionType.equals(action.storageKey),
          ))
        .getSingleOrNull();

    if (intervalDays == null || intervalDays < 1) {
      if (existing != null) {
        await (db.update(db.careSchedules)
              ..where((t) => t.id.equals(existing.id)))
            .write(const CareSchedulesCompanion(isEnabled: Value(false)));
      }
      return;
    }

    final anchorDay = lastCompletedAt != null
        ? LeafDateUtils.startOfDay(lastCompletedAt)
        : LeafDateUtils.startOfDay(fallbackStart);

    // If the user has never performed this action yet, make watering due today
    // so they can track right away? No — schedule from anchorDay + interval,
    // or if lastCompletedAt is null, start from today + intervalDays so a brand
    // new plant starts fresh unless they enter an older last-watered date.
    final nextDue = ScheduleCalculator.computeNextDue(
      fromDate: anchorDay,
      intervalDays: intervalDays,
    );

    if (existing == null) {
      await db.into(db.careSchedules).insert(
            CareSchedulesCompanion.insert(
              plantId: plantId,
              actionType: action.storageKey,
              intervalDays: intervalDays,
              lastCompletedAt: Value(lastCompletedAt),
              nextDueAt: nextDue,
              isEnabled: const Value(true),
            ),
          );
    } else {
      final intervalChanged = existing.intervalDays != intervalDays;
      final lastChanged = existing.lastCompletedAt != lastCompletedAt;
      final newNextDue = (intervalChanged || lastChanged || !existing.isEnabled)
          ? nextDue
          : existing.nextDueAt;

      await (db.update(db.careSchedules)
            ..where((t) => t.id.equals(existing.id)))
          .write(
        CareSchedulesCompanion(
          intervalDays: Value(intervalDays),
          lastCompletedAt: Value(lastCompletedAt),
          nextDueAt: Value(newNextDue),
          isEnabled: const Value(true),
        ),
      );
    }
  }

  Future<void> _updatePlantLastCare(
    int plantId,
    CareActionType action,
    DateTime? timestamp,
  ) async {
    final now = _now;
    switch (action) {
      case CareActionType.water:
        await (db.update(db.plants)..where((t) => t.id.equals(plantId))).write(
          PlantsCompanion(
            lastWateredAt: Value(timestamp),
            updatedAt: Value(now),
          ),
        );
      case CareActionType.fertilize:
        await (db.update(db.plants)..where((t) => t.id.equals(plantId))).write(
          PlantsCompanion(
            lastFertilizedAt: Value(timestamp),
            updatedAt: Value(now),
          ),
        );
      case CareActionType.prune:
        await (db.update(db.plants)..where((t) => t.id.equals(plantId))).write(
          PlantsCompanion(
            lastPrunedAt: Value(timestamp),
            updatedAt: Value(now),
          ),
        );
      case CareActionType.mist:
        await (db.update(db.plants)..where((t) => t.id.equals(plantId))).write(
          PlantsCompanion(
            lastMistedAt: Value(timestamp),
            updatedAt: Value(now),
          ),
        );
      case CareActionType.repot:
        await (db.update(db.plants)..where((t) => t.id.equals(plantId))).write(
          PlantsCompanion(updatedAt: Value(now)),
        );
    }
  }

  String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  PlantRecord _mapPlant(Plant row) => PlantRecord(
        id: row.id,
        name: row.name,
        species: row.species,
        room: row.room,
        lightLevel: LightLevel.tryParse(row.lightLevel) ?? LightLevel.medium,
        waterIntervalDays: row.waterIntervalDays,
        fertilizeIntervalDays: row.fertilizeIntervalDays,
        pruneIntervalDays: row.pruneIntervalDays,
        mistIntervalDays: row.mistIntervalDays,
        targetTempC: row.targetTempC,
        targetHumidityPct: row.targetHumidityPct,
        photoPath: row.photoPath,
        notes: row.notes,
        lastWateredAt: row.lastWateredAt,
        lastFertilizedAt: row.lastFertilizedAt,
        lastPrunedAt: row.lastPrunedAt,
        lastMistedAt: row.lastMistedAt,
        isArchived: row.isArchived,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  CareScheduleRecord _mapSchedule(CareSchedule row) => CareScheduleRecord(
        id: row.id,
        plantId: row.plantId,
        actionType: CareActionType.tryParse(row.actionType) ?? CareActionType.water,
        intervalDays: row.intervalDays,
        lastCompletedAt: row.lastCompletedAt,
        nextDueAt: row.nextDueAt,
        snoozedUntil: row.snoozedUntil,
        isEnabled: row.isEnabled,
      );

  CareLogRecord _mapLog(CareLog row) => CareLogRecord(
        id: row.id,
        plantId: row.plantId,
        actionType: CareActionType.tryParse(row.actionType) ?? CareActionType.water,
        performedAt: row.performedAt,
        notes: row.notes,
        wasSkipped: row.wasSkipped,
        previousDueAt: row.previousDueAt,
        previousLastCompletedAt: row.previousLastCompletedAt,
      );

  GrowthNoteRecord _mapGrowthNote(GrowthNote row) => GrowthNoteRecord(
        id: row.id,
        plantId: row.plantId,
        recordedAt: row.recordedAt,
        heightCm: row.heightCm,
        leafCount: row.leafCount,
        note: row.note,
      );

  UserPreferences _mapSettings(AppSetting row) => UserPreferences(
        themeMode: AppThemeChoice.tryParse(row.themeMode) ?? AppThemeChoice.system,
        unitSystem: UnitSystem.tryParse(row.unitSystem) ?? UnitSystem.metric,
        notificationsEnabled: row.notificationsEnabled,
        reminderHour: row.reminderHour,
        reminderMinute: row.reminderMinute,
        onboardingCompleted: row.onboardingCompleted,
        defaultGreetingName: row.defaultGreetingName,
        quietHoursEnabled: row.quietHoursEnabled,
        quietStartHour: row.quietStartHour,
        quietStartMinute: row.quietStartMinute,
        quietEndHour: row.quietEndHour,
        quietEndMinute: row.quietEndMinute,
        digestEnabled: row.digestEnabled,
        hemisphere: row.hemisphere,
      );

  BackupSettings _prefsToBackup(UserPreferences prefs) => BackupSettings(
        themeMode: prefs.themeMode,
        unitSystem: prefs.unitSystem,
        notificationsEnabled: prefs.notificationsEnabled,
        reminderHour: prefs.reminderHour,
        reminderMinute: prefs.reminderMinute,
        onboardingCompleted: prefs.onboardingCompleted,
        defaultGreetingName: prefs.defaultGreetingName,
      );

  PlantsCompanion _plantToCompanion(PlantRecord p) => PlantsCompanion.insert(
        id: Value(p.id),
        name: p.name,
        species: Value(p.species),
        room: Value(p.room),
        lightLevel: p.lightLevel.storageKey,
        waterIntervalDays: p.waterIntervalDays,
        fertilizeIntervalDays: Value(p.fertilizeIntervalDays),
        pruneIntervalDays: Value(p.pruneIntervalDays),
        mistIntervalDays: Value(p.mistIntervalDays),
        targetTempC: Value(p.targetTempC),
        targetHumidityPct: Value(p.targetHumidityPct),
        photoPath: Value(p.photoPath),
        notes: Value(p.notes),
        lastWateredAt: Value(p.lastWateredAt),
        lastFertilizedAt: Value(p.lastFertilizedAt),
        lastPrunedAt: Value(p.lastPrunedAt),
        lastMistedAt: Value(p.lastMistedAt),
        isArchived: Value(p.isArchived),
        createdAt: p.createdAt,
        updatedAt: p.updatedAt,
      );

  CareSchedulesCompanion _scheduleToCompanion(CareScheduleRecord s) =>
      CareSchedulesCompanion.insert(
        id: Value(s.id),
        plantId: s.plantId,
        actionType: s.actionType.storageKey,
        intervalDays: s.intervalDays,
        lastCompletedAt: Value(s.lastCompletedAt),
        nextDueAt: s.nextDueAt,
        snoozedUntil: Value(s.snoozedUntil),
        isEnabled: Value(s.isEnabled),
      );

  CareLogsCompanion _logToCompanion(CareLogRecord l) => CareLogsCompanion.insert(
        id: Value(l.id),
        plantId: l.plantId,
        actionType: l.actionType.storageKey,
        performedAt: l.performedAt,
        notes: Value(l.notes),
        wasSkipped: Value(l.wasSkipped),
        previousDueAt: Value(l.previousDueAt),
        previousLastCompletedAt: Value(l.previousLastCompletedAt),
      );

  GrowthNotesCompanion _growthToCompanion(GrowthNoteRecord n) =>
      GrowthNotesCompanion.insert(
        id: Value(n.id),
        plantId: n.plantId,
        recordedAt: n.recordedAt,
        heightCm: Value(n.heightCm),
        leafCount: Value(n.leafCount),
        note: Value(n.note),
      );
}
