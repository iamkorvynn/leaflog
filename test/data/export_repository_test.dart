import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/export_repository.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/export_records.dart';
import 'package:leaflog/domain/models/light_level.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => DateTime(2026, 12, 24, 9));
  });
  tearDown(() => db.close());

  test('CSV export starts with headers only when empty', () async {
    final csv = await repo.exportCsv(CsvExportKind.plants);
    expect(csv.split('\n').length, 1);
    expect(csv, contains('name'));
  });

  test('CSV export includes created plant and its watering', () async {
    final id = await repo.createPlant(const PlantDraft(
      name: 'Fern',
      room: 'Bath',
      lightLevel: LightLevel.medium,
      waterIntervalDays: 4,
    ));
    await repo.logCareAction(plantId: id, action: CareActionType.water);
    final plants = await repo.exportCsv(CsvExportKind.plants);
    expect(plants, contains('Fern'));
    final logs = await repo.exportCsv(CsvExportKind.careLogs);
    expect(logs, contains('Fern,water'));
  });

  test('backupSummary counts stored rows', () async {
    await repo.createPlant(const PlantDraft(
      name: 'Fern',
      lightLevel: LightLevel.medium,
      waterIntervalDays: 4,
    ));
    final summary = await repo.backupSummary();
    expect(summary.plantCount, 1);
    expect(summary.scheduleCount, greaterThanOrEqualTo(1));
    expect(summary.logCount, 0);
  });

  test('validateBackup round-trips an exported backup', () async {
    await repo.createPlant(const PlantDraft(
      name: 'Fern',
      lightLevel: LightLevel.medium,
      waterIntervalDays: 4,
    ));
    final json = await repo.exportBackupJson();
    final info = repo.validateBackup(json);
    expect(info.isValid, isTrue);
    expect(info.plantCount, 1);
  });
}
