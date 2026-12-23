import 'package:drift/drift.dart';

import '../domain/models/fertilizer_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for fertilizer application logs.
extension FertilizerRepositoryExtension on LeafLogRepository {
  /// Watches fertilizer logs newest-first, optionally filtered to [plantId].
  Stream<List<FertilizerLogRecord>> watchFertilizerLogs({int? plantId}) {
    final query = db.select(db.fertilizerLogs)
      ..orderBy([
        (t) => OrderingTerm.desc(t.appliedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    if (plantId != null) {
      query.where((t) => t.plantId.equals(plantId));
    }
    return query.watch().map((rows) => rows.map(_mapFertilizerLog).toList());
  }

  /// Inserts a new fertilizer log entry and returns its row ID.
  Future<int> addFertilizerLog({
    required int plantId,
    DateTime? appliedAt,
    required String productName,
    required double concentrationMlPerL,
    required double volumeMl,
    double? nitrogenPct,
    double? phosphorusPct,
    double? potassiumPct,
    String? note,
  }) {
    return db.into(db.fertilizerLogs).insert(
          FertilizerLogsCompanion.insert(
            plantId: plantId,
            appliedAt: appliedAt ?? repositoryNow(),
            productName: productName.trim(),
            concentrationMlPerL: concentrationMlPerL,
            volumeMl: volumeMl,
            nitrogenPct: Value(nitrogenPct),
            phosphorusPct: Value(phosphorusPct),
            potassiumPct: Value(potassiumPct),
            note: Value(nullIfBlank(note)),
          ),
        );
  }

  /// Deletes a single fertilizer log entry by its [logId].
  Future<void> deleteFertilizerLog(int logId) {
    return (db.delete(db.fertilizerLogs)..where((t) => t.id.equals(logId)))
        .go();
  }

  /// Fetches the most recent fertilizer log for [plantId], or `null` if none.
  Future<FertilizerLogRecord?> lastFertilizerLog(int plantId) async {
    final row = await (db.select(db.fertilizerLogs)
          ..where((t) => t.plantId.equals(plantId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.appliedAt),
            (t) => OrderingTerm.desc(t.id),
          ])
          ..limit(1))
        .getSingleOrNull();
    return row == null ? null : _mapFertilizerLog(row);
  }
}

FertilizerLogRecord _mapFertilizerLog(FertilizerLog row) => FertilizerLogRecord(
      id: row.id,
      plantId: row.plantId,
      appliedAt: row.appliedAt,
      productName: row.productName,
      concentrationMlPerL: row.concentrationMlPerL,
      volumeMl: row.volumeMl,
      nitrogenPct: row.nitrogenPct,
      phosphorusPct: row.phosphorusPct,
      potassiumPct: row.potassiumPct,
      note: row.note,
    );
