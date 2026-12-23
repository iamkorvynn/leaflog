import '../models/export_records.dart';
import '../models/plant_records.dart';
import 'backup_serializer.dart';

/// CSV generation and detailed backup validation.
abstract final class ExportLogic {
  /// RFC 4180-style escaping: quote when needed, double inner quotes.
  static String csvEscape(Object? value) {
    if (value == null) return '';
    final text = value.toString();
    if (text.contains(',') ||
        text.contains('"') ||
        text.contains('\n') ||
        text.contains('\r')) {
      return '"${text.replaceAll('"', '""')}"';
    }
    return text;
  }

  static String _row(List<Object?> cells) => cells.map(csvEscape).join(',');

  static String _date(DateTime? value) => value?.toIso8601String() ?? '';

  static String plantsToCsv(List<PlantRecord> plants) {
    final lines = <String>[
      _row([
        'id', 'name', 'species', 'room', 'light_level',
        'water_interval_days', 'fertilize_interval_days',
        'prune_interval_days', 'mist_interval_days', 'target_temp_c',
        'target_humidity_pct', 'archived', 'created_at', 'notes',
      ]),
      for (final p in plants)
        _row([
          p.id, p.name, p.species, p.room, p.lightLevel.storageKey,
          p.waterIntervalDays, p.fertilizeIntervalDays,
          p.pruneIntervalDays, p.mistIntervalDays, p.targetTempC,
          p.targetHumidityPct, p.isArchived, _date(p.createdAt), p.notes,
        ]),
    ];
    return lines.join('\n');
  }

  static String careLogsToCsv(
    List<CareLogRecord> logs, {
    Map<int, String> plantNames = const {},
  }) {
    final lines = <String>[
      _row(['id', 'plant_id', 'plant_name', 'action', 'performed_at',
          'skipped', 'notes']),
      for (final l in logs)
        _row([
          l.id, l.plantId, plantNames[l.plantId] ?? '', l.actionType.storageKey,
          _date(l.performedAt), l.wasSkipped, l.notes,
        ]),
    ];
    return lines.join('\n');
  }

  static String growthNotesToCsv(
    List<GrowthNoteRecord> notes, {
    Map<int, String> plantNames = const {},
  }) {
    final lines = <String>[
      _row(['id', 'plant_id', 'plant_name', 'recorded_at', 'height_cm',
          'leaf_count', 'note']),
      for (final n in notes)
        _row([
          n.id, n.plantId, plantNames[n.plantId] ?? '', _date(n.recordedAt),
          n.heightCm, n.leafCount, n.note,
        ]),
    ];
    return lines.join('\n');
  }

  static int csvRowCount(String csv) {
    if (csv.trim().isEmpty) return 0;
    return csv.split('\n').length - 1;
  }

  static String backupVersionLabel(int? version) {
    if (version == null) return 'Unknown version';
    if (version == kLeafLogBackupSchemaVersion) {
      return 'Backup format v$version (current)';
    }
    if (version < kLeafLogBackupSchemaVersion) {
      return 'Backup format v$version (older, supported)';
    }
    return 'Backup format v$version (newer than this app)';
  }

  /// Validates a backup without importing it, adding referential checks
  /// (duplicate plant ids, orphan schedules/logs/notes) on top of the
  /// serializer's structural validation.
  static BackupInfo validateBackupJsonDetailed(String jsonString) {
    final result = BackupSerializer.decodeAndValidate(jsonString);
    if (!result.isValid || result.backup == null) {
      return BackupInfo(isValid: false, errors: result.errors);
    }
    final backup = result.backup!;
    final errors = <String>[];
    final plantIds = <int>{};
    for (final plant in backup.plants) {
      if (!plantIds.add(plant.id)) {
        errors.add('Duplicate plant id ${plant.id}.');
      }
    }
    for (final s in backup.schedules) {
      if (!plantIds.contains(s.plantId)) {
        errors.add('Schedule ${s.id} references missing plant ${s.plantId}.');
      }
    }
    for (final l in backup.logs) {
      if (!plantIds.contains(l.plantId)) {
        errors.add('Care log ${l.id} references missing plant ${l.plantId}.');
      }
    }
    for (final n in backup.growthNotes) {
      if (!plantIds.contains(n.plantId)) {
        errors.add('Growth note ${n.id} references missing plant ${n.plantId}.');
      }
    }
    return BackupInfo(
      isValid: errors.isEmpty,
      errors: errors,
      schemaVersion: backup.schemaVersion,
      exportedAt: backup.exportedAt,
      plantCount: backup.plants.length,
      scheduleCount: backup.schedules.length,
      logCount: backup.logs.length,
      growthNoteCount: backup.growthNotes.length,
    );
  }

  static List<String> restorePreviewLines(BackupInfo info) {
    if (!info.isValid) {
      return ['This backup cannot be imported:', ...info.errors];
    }
    return [
      backupVersionLabel(info.schemaVersion),
      '${info.plantCount} plants',
      '${info.scheduleCount} care schedules',
      '${info.logCount} care logs',
      '${info.growthNoteCount} growth notes',
      'Importing replaces all current LeafLog data.',
    ];
  }
}
