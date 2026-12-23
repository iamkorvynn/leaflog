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

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local SQLite database powered by Drift.
@DriftDatabase(
  tables: [Plants, CareSchedules, CareLogs, GrowthNotes, AppSettings],
)
class LeafLogDatabase extends _$LeafLogDatabase {
  LeafLogDatabase(super.e);

  /// Opens an in-memory database suitable for unit/widget tests.
  factory LeafLogDatabase.inMemory() =>
      LeafLogDatabase(NativeDatabase.memory());

  /// Opens the persistent on-device SQLite database file.
  factory LeafLogDatabase.persistent() => LeafLogDatabase(_openConnection());

  @override
  int get schemaVersion => 1;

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
          // Future schema migrations go here sequentially (`if (from < 2) ...`).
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
