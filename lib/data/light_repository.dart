import 'package:drift/drift.dart';

import '../domain/models/light_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for plant light exposure logs.
extension LightRepositoryExtension on LeafLogRepository {
  /// Watches light exposure logs newest-first, optionally filtered to [plantId].
  Stream<List<LightLogRecord>> watchLightLogs({int? plantId}) {
    final query = db.select(db.lightLogs)
      ..orderBy([
        (t) => OrderingTerm.desc(t.recordedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    if (plantId != null) {
      query.where((t) => t.plantId.equals(plantId));
    }
    return query.watch().map((rows) => rows.map(_mapLightLog).toList());
  }

  /// Inserts a new light exposure log entry and returns its row ID.
  Future<int> addLightLog({
    required int plantId,
    DateTime? recordedAt,
    required double hoursOfLight,
    int? intensityLux,
    String? location,
    String? note,
  }) {
    return db.into(db.lightLogs).insert(
          LightLogsCompanion.insert(
            plantId: plantId,
            recordedAt: recordedAt ?? repositoryNow(),
            hoursOfLight: hoursOfLight,
            intensityLux: Value(intensityLux),
            location: Value(nullIfBlank(location)),
            note: Value(nullIfBlank(note)),
          ),
        );
  }

  /// Deletes a single light exposure log entry by its [logId].
  Future<void> deleteLightLog(int logId) {
    return (db.delete(db.lightLogs)..where((t) => t.id.equals(logId))).go();
  }
}

LightLogRecord _mapLightLog(LightLog row) => LightLogRecord(
      id: row.id,
      plantId: row.plantId,
      recordedAt: row.recordedAt,
      hoursOfLight: row.hoursOfLight,
      intensityLux: row.intensityLux,
      location: row.location,
      note: row.note,
    );
