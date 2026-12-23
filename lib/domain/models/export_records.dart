/// Kinds of CSV export LeafLog can generate from local data.
enum CsvExportKind {
  plants,
  careLogs,
  growthNotes;

  String get label => switch (this) {
        CsvExportKind.plants => 'Plants',
        CsvExportKind.careLogs => 'Care logs',
        CsvExportKind.growthNotes => 'Growth notes',
      };

  String get description => switch (this) {
        CsvExportKind.plants => 'One row per plant with schedule intervals',
        CsvExportKind.careLogs => 'Every completed and skipped care action',
        CsvExportKind.growthNotes => 'Dated height and leaf-count records',
      };

  String get fileName => switch (this) {
        CsvExportKind.plants => 'leaflog-plants.csv',
        CsvExportKind.careLogs => 'leaflog-care-logs.csv',
        CsvExportKind.growthNotes => 'leaflog-growth-notes.csv',
      };
}

/// Detailed report about a candidate backup file, before any import.
class BackupInfo {
  const BackupInfo({
    required this.isValid,
    required this.errors,
    this.schemaVersion,
    this.exportedAt,
    this.plantCount = 0,
    this.scheduleCount = 0,
    this.logCount = 0,
    this.growthNoteCount = 0,
  });

  final bool isValid;
  final List<String> errors;
  final int? schemaVersion;
  final DateTime? exportedAt;
  final int plantCount;
  final int scheduleCount;
  final int logCount;
  final int growthNoteCount;

  int get totalRecords =>
      plantCount + scheduleCount + logCount + growthNoteCount;
}

/// Row counts currently stored on device.
class BackupSummary {
  const BackupSummary({
    required this.plantCount,
    required this.scheduleCount,
    required this.logCount,
    required this.growthNoteCount,
  });

  final int plantCount;
  final int scheduleCount;
  final int logCount;
  final int growthNoteCount;
}
