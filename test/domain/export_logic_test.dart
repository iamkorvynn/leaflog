import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/backup_serializer.dart';
import 'package:leaflog/domain/logic/export_logic.dart';
import 'package:leaflog/domain/models/app_preferences.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';
import 'package:leaflog/domain/models/units.dart';

PlantRecord _plant(int id, String name) => PlantRecord(
      id: id,
      name: name,
      room: 'Kitchen',
      lightLevel: LightLevel.brightIndirect,
      waterIntervalDays: 7,
      notes: 'likes "bright", indirect light',
      createdAt: DateTime(2026, 12, 1),
      updatedAt: DateTime(2026, 12, 1),
    );

LeafLogBackup _backup({
  List<PlantRecord>? plants,
  List<CareScheduleRecord>? schedules,
}) {
  return LeafLogBackup(
    schemaVersion: kLeafLogBackupSchemaVersion,
    exportedAt: DateTime.utc(2026, 12, 24),
    settings: const BackupSettings(
      themeMode: AppThemeChoice.system,
      unitSystem: UnitSystem.metric,
      notificationsEnabled: false,
      reminderHour: 9,
      reminderMinute: 0,
      onboardingCompleted: true,
    ),
    plants: plants ?? [_plant(1, 'Fern')],
    schedules: schedules ?? const [],
    logs: const [],
    growthNotes: const [],
  );
}

void main() {
  test('csvEscape quotes commas, quotes, and newlines', () {
    expect(ExportLogic.csvEscape('plain'), 'plain');
    expect(ExportLogic.csvEscape('a,b'), '"a,b"');
    expect(ExportLogic.csvEscape('say "hi"'), '"say ""hi"""');
    expect(ExportLogic.csvEscape(null), '');
    expect(ExportLogic.csvEscape(42), '42');
  });

  test('plantsToCsv has header, rows, and escaped notes', () {
    final csv = ExportLogic.plantsToCsv([_plant(1, 'Fern'), _plant(2, 'Ivy')]);
    final lines = csv.split('\n');
    expect(lines.first, contains('water_interval_days'));
    expect(lines.length, 3);
    expect(csv, contains('"likes ""bright"", indirect light"'));
    expect(ExportLogic.csvRowCount(csv), 2);
  });

  test('careLogsToCsv resolves plant names', () {
    final csv = ExportLogic.careLogsToCsv(
      [
        CareLogRecord(
          id: 1,
          plantId: 7,
          actionType: CareActionType.water,
          performedAt: DateTime(2026, 12, 24),
        ),
      ],
      plantNames: const {7: 'Fern'},
    );
    expect(csv, contains('7,Fern,water'));
  });

  test('growthNotesToCsv includes measurements', () {
    final csv = ExportLogic.growthNotesToCsv([
      GrowthNoteRecord(
        id: 1,
        plantId: 1,
        recordedAt: DateTime(2026, 12, 24),
        heightCm: 32.5,
        leafCount: 12,
      ),
    ]);
    expect(csv, contains('32.5,12'));
  });

  test('valid backup passes detailed validation with counts', () {
    final json = BackupSerializer.encode(_backup());
    final info = ExportLogic.validateBackupJsonDetailed(json);
    expect(info.isValid, isTrue);
    expect(info.plantCount, 1);
    expect(info.schemaVersion, kLeafLogBackupSchemaVersion);
    expect(ExportLogic.restorePreviewLines(info).first,
        contains('current'));
  });

  test('orphan schedule reference is reported', () {
    final json = BackupSerializer.encode(_backup(
      schedules: [
        CareScheduleRecord(
          id: 9,
          plantId: 99,
          actionType: CareActionType.water,
          intervalDays: 7,
          nextDueAt: DateTime(2026, 12, 25),
        ),
      ],
    ));
    final info = ExportLogic.validateBackupJsonDetailed(json);
    expect(info.isValid, isFalse);
    expect(info.errors.join(), contains('references a missing plant'));
  });

  test('duplicate plant ids are reported', () {
    final json = BackupSerializer.encode(
      _backup(plants: [_plant(1, 'Fern'), _plant(1, 'Ivy')]),
    );
    final info = ExportLogic.validateBackupJsonDetailed(json);
    expect(info.isValid, isFalse);
    expect(info.errors.join(), contains('is duplicated'));
  });

  test('garbage input is invalid with errors', () {
    final info = ExportLogic.validateBackupJsonDetailed('not json');
    expect(info.isValid, isFalse);
    expect(info.errors, isNotEmpty);
    expect(ExportLogic.backupVersionLabel(null), 'Unknown version');
    expect(ExportLogic.backupVersionLabel(99), contains('newer'));
  });
}
