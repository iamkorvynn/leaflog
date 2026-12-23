import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'leaflog_database.g.dart';

/// User plants table. Starts completely empty — never pre-populated.
@TableIndex(name: 'idx_plants_archived', columns: {#isArchived})
@TableIndex(name: 'idx_plants_room', columns: {#room})
@TableIndex(name: 'idx_plants_name', columns: {#name})
class Plants extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get species => text().nullable()();
  TextColumn get room => text().nullable()();
  TextColumn get lightLevel => text()();
  IntColumn get waterIntervalDays => integer()();
  IntColumn get fertilizeIntervalDays => integer().nullable()();
  IntColumn get pruneIntervalDays => integer().nullable()();
  IntColumn get mistIntervalDays => integer().nullable()();
  RealColumn get targetTempC => real().nullable()();
  IntColumn get targetHumidityPct => integer().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get lastWateredAt => dateTime().nullable()();
  DateTimeColumn get lastFertilizedAt => dateTime().nullable()();
  DateTimeColumn get lastPrunedAt => dateTime().nullable()();
  DateTimeColumn get lastMistedAt => dateTime().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Recurring care schedules per plant and action type.
@TableIndex(
  name: 'idx_schedules_plant_action_unique',
  columns: {#plantId, #actionType},
  unique: true,
)
@TableIndex(name: 'idx_schedules_next_due', columns: {#nextDueAt})
class CareSchedules extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  TextColumn get actionType => text()();
  IntColumn get intervalDays => integer()();
  DateTimeColumn get lastCompletedAt => dateTime().nullable()();
  DateTimeColumn get nextDueAt => dateTime()();
  DateTimeColumn get snoozedUntil => dateTime().nullable()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
}

/// Historical record of completed and skipped care events.
@TableIndex(name: 'idx_logs_plant_id', columns: {#plantId})
@TableIndex(name: 'idx_logs_performed_at', columns: {#performedAt})
@TableIndex(name: 'idx_logs_action_type', columns: {#actionType})
class CareLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  TextColumn get actionType => text()();
  DateTimeColumn get performedAt => dateTime()();
  TextColumn get notes => text().nullable()();
  BoolColumn get wasSkipped => boolean().withDefault(const Constant(false))();
  DateTimeColumn get previousDueAt => dateTime().nullable()();
  DateTimeColumn get previousLastCompletedAt => dateTime().nullable()();
}

/// Dated growth notes and physical measurements per plant.
@TableIndex(name: 'idx_growth_plant_id', columns: {#plantId})
@TableIndex(name: 'idx_growth_recorded_at', columns: {#recordedAt})
class GrowthNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get recordedAt => dateTime()();
  RealColumn get heightCm => real().nullable()();
  IntColumn get leafCount => integer().nullable()();
  TextColumn get note => text().nullable()();
}

/// Singleton user preferences row (id = 1).
class AppSettings extends Table {
  IntColumn get id => integer()();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  TextColumn get unitSystem => text().withDefault(const Constant('metric'))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get reminderHour => integer().withDefault(const Constant(9))();
  IntColumn get reminderMinute => integer().withDefault(const Constant(0))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  TextColumn get defaultGreetingName => text().nullable()();
  BoolColumn get quietHoursEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get quietStartHour => integer().withDefault(const Constant(22))();
  IntColumn get quietStartMinute => integer().withDefault(const Constant(0))();
  IntColumn get quietEndHour => integer().withDefault(const Constant(7))();
  IntColumn get quietEndMinute => integer().withDefault(const Constant(0))();
  BoolColumn get digestEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get hemisphere =>
      text().withDefault(const Constant('northern'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Dated plant health score snapshots.
@TableIndex(name: 'idx_health_snapshots_plant_id', columns: {#plantId})
@TableIndex(name: 'idx_health_snapshots_recorded_at', columns: {#recordedAt})
class HealthSnapshots extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get recordedAt => dateTime()();
  IntColumn get scorePercent => integer()();
  TextColumn get note => text().nullable()();
}

/// User-entered weather observations.
@TableIndex(name: 'idx_weather_entries_recorded_at', columns: {#recordedAt})
class WeatherEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get condition => text()();
  RealColumn get tempC => real().nullable()();
  IntColumn get humidityPct => integer().nullable()();
  RealColumn get rainfallMm => real().nullable()();
  TextColumn get note => text().nullable()();
}

/// Detailed fertilizer application logs per plant.
@TableIndex(name: 'idx_fertilizer_logs_plant_id', columns: {#plantId})
@TableIndex(name: 'idx_fertilizer_logs_applied_at', columns: {#appliedAt})
class FertilizerLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get appliedAt => dateTime()();
  TextColumn get productName => text()();
  RealColumn get concentrationMlPerL => real()();
  RealColumn get volumeMl => real()();
  RealColumn get nitrogenPct => real().nullable()();
  RealColumn get phosphorusPct => real().nullable()();
  RealColumn get potassiumPct => real().nullable()();
  TextColumn get note => text().nullable()();
}

/// Dated light exposure logs per plant.
@TableIndex(name: 'idx_light_logs_plant_id', columns: {#plantId})
@TableIndex(name: 'idx_light_logs_recorded_at', columns: {#recordedAt})
class LightLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get recordedAt => dateTime()();
  RealColumn get hoursOfLight => real()();
  IntColumn get intensityLux => integer().nullable()();
  TextColumn get location => text().nullable()();
  TextColumn get note => text().nullable()();
}

/// Pest and disease incidents per plant.
@TableIndex(name: 'idx_pest_incidents_plant_id', columns: {#plantId})
@TableIndex(name: 'idx_pest_incidents_detected_at', columns: {#detectedAt})
class PestIncidents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get detectedAt => dateTime()();
  TextColumn get pestName => text()();
  TextColumn get severity => text()();
  TextColumn get status => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get resolvedAt => dateTime().nullable()();
}

/// Treatments applied to a pest incident.
@TableIndex(name: 'idx_pest_treatments_incident_id', columns: {#incidentId})
@TableIndex(name: 'idx_pest_treatments_treated_at', columns: {#treatedAt})
class PestTreatments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get incidentId =>
      integer().references(PestIncidents, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get treatedAt => dateTime()();
  TextColumn get treatment => text()();
  TextColumn get note => text().nullable()();
}

/// Plant propagation tracking records.
@TableIndex(name: 'idx_propagations_parent_plant_id', columns: {#parentPlantId})
@TableIndex(name: 'idx_propagations_started_at', columns: {#startedAt})
class Propagations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get parentPlantId => integer()
      .nullable()
      .references(Plants, #id, onDelete: KeyAction.setNull)();
  TextColumn get method => text()();
  DateTimeColumn get startedAt => dateTime()();
  TextColumn get status => text()();
  DateTimeColumn get rootedAt => dateTime().nullable()();
  DateTimeColumn get pottedAt => dateTime().nullable()();
  TextColumn get note => text().nullable()();
}

/// Custom user tags assigned to plants.
@TableIndex(
  name: 'idx_plant_tags_plant_tag_unique',
  columns: {#plantId, #tag},
  unique: true,
)
@TableIndex(name: 'idx_plant_tags_plant_id', columns: {#plantId})
class PlantTags extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  TextColumn get tag => text()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Plants the user wishes to acquire.
@TableIndex(name: 'idx_wishlist_items_created_at', columns: {#createdAt})
class WishlistItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get species => text().nullable()();
  TextColumn get priority => text()();
  IntColumn get targetPriceCents => integer().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isAcquired => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get acquiredAt => dateTime().nullable()();
}

/// Unlocked garden milestones.
@TableIndex(name: 'idx_achievement_unlocks_unlocked_at', columns: {#unlockedAt})
class AchievementUnlocks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get achievementKey => text().unique()();
  DateTimeColumn get unlockedAt => dateTime()();
}

/// Saved filter and sort presets for the plants library.
@TableIndex(name: 'idx_saved_filters_created_at', columns: {#createdAt})
class SavedFilters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get query => text()();
  TextColumn get room => text().nullable()();
  TextColumn get lightLevel => text().nullable()();
  TextColumn get sortKey => text()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Additional dated photos attached to a plant.
@TableIndex(name: 'idx_plant_photos_plant_id', columns: {#plantId})
@TableIndex(name: 'idx_plant_photos_taken_at', columns: {#takenAt})
class PlantPhotos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plantId =>
      integer().references(Plants, #id, onDelete: KeyAction.cascade)();
  TextColumn get photoPath => text()();
  DateTimeColumn get takenAt => dateTime()();
  TextColumn get caption => text().nullable()();
}

/// Local SQLite database powered by Drift.
@DriftDatabase(
  tables: [
    Plants,
    CareSchedules,
    CareLogs,
    GrowthNotes,
    AppSettings,
    HealthSnapshots,
    WeatherEntries,
    FertilizerLogs,
    LightLogs,
    PestIncidents,
    PestTreatments,
    Propagations,
    PlantTags,
    WishlistItems,
    AchievementUnlocks,
    SavedFilters,
    PlantPhotos,
  ],
)
class LeafLogDatabase extends _$LeafLogDatabase {
  LeafLogDatabase(super.e);

  /// Opens an in-memory database suitable for unit/widget tests.
  factory LeafLogDatabase.inMemory() =>
      LeafLogDatabase(NativeDatabase.memory());

  /// Opens the persistent on-device SQLite database file.
  factory LeafLogDatabase.persistent() => LeafLogDatabase(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(appSettings).insert(
            AppSettingsCompanion.insert(
              id: const Value(1),
            ),
            mode: InsertMode.insertOrIgnore,
          );
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(healthSnapshots);
            await m.createTable(weatherEntries);
            await m.createTable(fertilizerLogs);
            await m.createTable(lightLogs);
            await m.createTable(pestIncidents);
            await m.createTable(pestTreatments);
            await m.createTable(propagations);
            await m.createTable(plantTags);
            await m.createTable(wishlistItems);
            await m.createTable(achievementUnlocks);
            await m.createTable(savedFilters);
            await m.createTable(plantPhotos);

            await m.addColumn(appSettings, appSettings.quietHoursEnabled);
            await m.addColumn(appSettings, appSettings.quietStartHour);
            await m.addColumn(appSettings, appSettings.quietStartMinute);
            await m.addColumn(appSettings, appSettings.quietEndHour);
            await m.addColumn(appSettings, appSettings.quietEndMinute);
            await m.addColumn(appSettings, appSettings.digestEnabled);
            await m.addColumn(appSettings, appSettings.hemisphere);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON;');
          if (details.wasCreated) {
            // Confirm settings row exists without adding any plants or logs.
            await into(appSettings).insert(
              AppSettingsCompanion.insert(id: const Value(1)),
              mode: InsertMode.insertOrIgnore,
            );
          }
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'leaflog.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
