import 'package:drift/drift.dart';

import '../domain/logic/health_logic.dart';
import '../domain/models/health_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for plant health score snapshots.
extension HealthRepositoryExtension on LeafLogRepository {
  /// Watches health snapshots newest-first, optionally filtered to [plantId].
  Stream<List<HealthSnapshotRecord>> watchHealthSnapshots({int? plantId}) {
    final query = db.select(db.healthSnapshots)
      ..orderBy([
        (t) => OrderingTerm.desc(t.recordedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    if (plantId != null) {
      query.where((t) => t.plantId.equals(plantId));
    }
    return query.watch().map((rows) => rows.map(_mapHealthSnapshot).toList());
  }

  /// Inserts a new health snapshot, clamping [scorePercent] to 0–100.
  Future<int> addHealthSnapshot({
    required int plantId,
    DateTime? recordedAt,
    required int scorePercent,
    String? note,
  }) {
    return db.into(db.healthSnapshots).insert(
          HealthSnapshotsCompanion.insert(
            plantId: plantId,
            recordedAt: recordedAt ?? repositoryNow(),
            scorePercent: HealthLogic.clampScore(scorePercent),
            note: Value(nullIfBlank(note)),
          ),
        );
  }

  /// Deletes a single health snapshot by its [snapshotId].
  Future<void> deleteHealthSnapshot(int snapshotId) {
    return (db.delete(db.healthSnapshots)
          ..where((t) => t.id.equals(snapshotId)))
        .go();
  }

  /// Fetches the most recent health snapshot for [plantId], or `null` if none.
  Future<HealthSnapshotRecord?> latestHealthSnapshot(int plantId) async {
    final row = await (db.select(db.healthSnapshots)
          ..where((t) => t.plantId.equals(plantId))
          ..orderBy([
            (t) => OrderingTerm.desc(t.recordedAt),
            (t) => OrderingTerm.desc(t.id),
          ])
          ..limit(1))
        .getSingleOrNull();
    return row == null ? null : _mapHealthSnapshot(row);
  }
}

HealthSnapshotRecord _mapHealthSnapshot(HealthSnapshot row) =>
    HealthSnapshotRecord(
      id: row.id,
      plantId: row.plantId,
      recordedAt: row.recordedAt,
      scorePercent: row.scorePercent,
      note: row.note,
    );
