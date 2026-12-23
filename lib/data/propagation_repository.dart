import 'package:drift/drift.dart';

import '../domain/models/propagation_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for plant propagation tracking records.
extension PropagationRepositoryExtension on LeafLogRepository {
  /// Watches propagations newest-first, optionally filtered to [parentPlantId].
  Stream<List<PropagationRecord>> watchPropagations({int? parentPlantId}) {
    final query = db.select(db.propagations)
      ..orderBy([
        (t) => OrderingTerm.desc(t.startedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    if (parentPlantId != null) {
      query.where((t) => t.parentPlantId.equals(parentPlantId));
    }
    return query.watch().map((rows) => rows.map(_mapPropagation).toList());
  }

  /// Inserts a new propagation record and returns its row ID.
  Future<int> addPropagation({
    int? parentPlantId,
    required PropagationMethod method,
    DateTime? startedAt,
    PropagationStatus status = PropagationStatus.started,
    DateTime? rootedAt,
    DateTime? pottedAt,
    String? note,
  }) {
    final now = repositoryNow();
    final effectiveStartedAt = startedAt ?? now;
    final DateTime? effectiveRootedAt;
    final DateTime? effectivePottedAt;

    switch (status) {
      case PropagationStatus.started:
      case PropagationStatus.rooting:
      case PropagationStatus.failed:
        effectiveRootedAt = rootedAt;
        effectivePottedAt = pottedAt;
      case PropagationStatus.rooted:
        effectiveRootedAt = rootedAt ?? now;
        effectivePottedAt = pottedAt;
      case PropagationStatus.potted:
        effectiveRootedAt = rootedAt ?? now;
        effectivePottedAt = pottedAt ?? now;
    }

    return db.into(db.propagations).insert(
          PropagationsCompanion.insert(
            parentPlantId: Value(parentPlantId),
            method: method.storageKey,
            startedAt: effectiveStartedAt,
            status: status.storageKey,
            rootedAt: Value(effectiveRootedAt),
            pottedAt: Value(effectivePottedAt),
            note: Value(nullIfBlank(note)),
          ),
        );
  }

  /// Updates the lifecycle [status] of [propagationId], maintaining `rootedAt`
  /// and `pottedAt` timestamps consistently.
  Future<void> updatePropagationStatus(
    int propagationId,
    PropagationStatus status, {
    DateTime? rootedAt,
    DateTime? pottedAt,
  }) async {
    final existing = await (db.select(db.propagations)
          ..where((t) => t.id.equals(propagationId)))
        .getSingleOrNull();
    if (existing == null) return;

    final now = repositoryNow();
    final DateTime? nextRootedAt;
    final DateTime? nextPottedAt;

    switch (status) {
      case PropagationStatus.started:
      case PropagationStatus.rooting:
        nextRootedAt = rootedAt;
        nextPottedAt = pottedAt;
      case PropagationStatus.rooted:
        nextRootedAt = rootedAt ?? existing.rootedAt ?? now;
        nextPottedAt = pottedAt;
      case PropagationStatus.potted:
        nextRootedAt = rootedAt ?? existing.rootedAt ?? now;
        nextPottedAt = pottedAt ?? existing.pottedAt ?? now;
      case PropagationStatus.failed:
        nextRootedAt = rootedAt ?? existing.rootedAt;
        nextPottedAt = pottedAt ?? existing.pottedAt;
    }

    await (db.update(db.propagations)
          ..where((t) => t.id.equals(propagationId)))
        .write(
      PropagationsCompanion(
        status: Value(status.storageKey),
        rootedAt: Value(nextRootedAt),
        pottedAt: Value(nextPottedAt),
      ),
    );
  }

  /// Deletes a single propagation record by [propagationId].
  Future<void> deletePropagation(int propagationId) {
    return (db.delete(db.propagations)
          ..where((t) => t.id.equals(propagationId)))
        .go();
  }

  /// Restores a previously deleted propagation record for Undo actions.
  Future<void> restorePropagation(PropagationRecord record) {
    return db.into(db.propagations).insert(
          PropagationsCompanion.insert(
            id: Value(record.id),
            parentPlantId: Value(record.parentPlantId),
            method: record.method.storageKey,
            startedAt: record.startedAt,
            status: record.status.storageKey,
            rootedAt: Value(record.rootedAt),
            pottedAt: Value(record.pottedAt),
            note: Value(nullIfBlank(record.note)),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }
}

PropagationRecord _mapPropagation(Propagation row) => PropagationRecord(
      id: row.id,
      parentPlantId: row.parentPlantId,
      method: PropagationMethod.tryParse(row.method) ??
          PropagationMethod.stemCutting,
      startedAt: row.startedAt,
      status: PropagationStatus.tryParse(row.status) ??
          PropagationStatus.started,
      rootedAt: row.rootedAt,
      pottedAt: row.pottedAt,
      note: row.note,
    );
