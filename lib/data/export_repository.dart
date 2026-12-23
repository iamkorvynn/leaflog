import '../domain/logic/export_logic.dart';
import '../domain/models/export_records.dart';
import 'leaflog_repository.dart';

/// Repository extension for CSV export and backup inspection.
extension ExportRepositoryExtension on LeafLogRepository {
  /// Generates CSV text for [kind] from current on-device data.
  Future<String> exportCsv(CsvExportKind kind) async {
    final plants = await getAllPlants();
    final names = {for (final p in plants) p.id: p.name};
    switch (kind) {
      case CsvExportKind.plants:
        return ExportLogic.plantsToCsv(plants);
      case CsvExportKind.careLogs:
        final logs = await watchLogs().first;
        return ExportLogic.careLogsToCsv(logs, plantNames: names);
      case CsvExportKind.growthNotes:
        final notes = await watchGrowthNotes().first;
        return ExportLogic.growthNotesToCsv(notes, plantNames: names);
    }
  }

  /// Validates [jsonString] in detail without changing any data.
  BackupInfo validateBackup(String jsonString) {
    return ExportLogic.validateBackupJsonDetailed(jsonString);
  }

  Future<BackupSummary> backupSummary() async {
    final plants = await db.select(db.plants).get();
    final schedules = await db.select(db.careSchedules).get();
    final logs = await db.select(db.careLogs).get();
    final growth = await db.select(db.growthNotes).get();
    return BackupSummary(
      plantCount: plants.length,
      scheduleCount: schedules.length,
      logCount: logs.length,
      growthNoteCount: growth.length,
    );
  }
}
