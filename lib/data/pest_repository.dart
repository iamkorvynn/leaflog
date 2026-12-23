import 'package:drift/drift.dart';

import '../domain/models/pest_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for pest incidents and their treatment logs.
extension PestRepositoryExtension on LeafLogRepository {
  /// Watches pest incidents newest-first, optionally filtered to [plantId].
  Stream<List<PestIncidentRecord>> watchPestIncidents({int? plantId}) {
    final query = db.select(db.pestIncidents)
      ..orderBy([
        (t) => OrderingTerm.desc(t.detectedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    if (plantId != null) {
      query.where((t) => t.plantId.equals(plantId));
    }
    return query.watch().map((rows) => rows.map(_mapPestIncident).toList());
  }

  /// Inserts a new pest incident and returns its row ID.
  Future<int> addPestIncident({
    required int plantId,
    DateTime? detectedAt,
    required String pestName,
    required PestSeverity severity,
    PestStatus status = PestStatus.active,
    String? note,
    DateTime? resolvedAt,
  }) {
    final now = repositoryNow();
    final resolvedTimestamp =
        status.isResolved ? (resolvedAt ?? now) : null;
    return db.into(db.pestIncidents).insert(
          PestIncidentsCompanion.insert(
            plantId: plantId,
            detectedAt: detectedAt ?? now,
            pestName: pestName.trim(),
            severity: severity.storageKey,
            status: status.storageKey,
            note: Value(nullIfBlank(note)),
            resolvedAt: Value(resolvedTimestamp),
          ),
        );
  }

  /// Updates the status of [incidentId], setting or clearing `resolvedAt`.
  Future<void> updatePestIncidentStatus(
    int incidentId,
    PestStatus status, {
    DateTime? resolvedAt,
  }) {
    final resolvedTimestamp =
        status.isResolved ? (resolvedAt ?? repositoryNow()) : null;
    return (db.update(db.pestIncidents)..where((t) => t.id.equals(incidentId)))
        .write(
      PestIncidentsCompanion(
        status: Value(status.storageKey),
        resolvedAt: Value(resolvedTimestamp),
      ),
    );
  }

  /// Deletes a pest incident and cascades to its treatments.
  Future<void> deletePestIncident(int incidentId) {
    return (db.delete(db.pestIncidents)..where((t) => t.id.equals(incidentId)))
        .go();
  }

  /// Restores a deleted pest incident along with its treatments for Undo.
  Future<void> restorePestIncident({
    required PestIncidentRecord incident,
    List<PestTreatmentRecord> treatments = const [],
  }) {
    return db.transaction(() async {
      await db.into(db.pestIncidents).insert(
            PestIncidentsCompanion.insert(
              id: Value(incident.id),
              plantId: incident.plantId,
              detectedAt: incident.detectedAt,
              pestName: incident.pestName,
              severity: incident.severity.storageKey,
              status: incident.status.storageKey,
              note: Value(nullIfBlank(incident.note)),
              resolvedAt: Value(incident.resolvedAt),
            ),
            mode: InsertMode.insertOrReplace,
          );
      for (final treatment in treatments) {
        await db.into(db.pestTreatments).insert(
              PestTreatmentsCompanion.insert(
                id: Value(treatment.id),
                incidentId: incident.id,
                treatedAt: treatment.treatedAt,
                treatment: treatment.treatment,
                note: Value(nullIfBlank(treatment.note)),
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
    });
  }

  /// Watches treatments for a single [incidentId], newest first.
  Stream<List<PestTreatmentRecord>> watchTreatments(int incidentId) {
    final query = db.select(db.pestTreatments)
      ..where((t) => t.incidentId.equals(incidentId))
      ..orderBy([
        (t) => OrderingTerm.desc(t.treatedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    return query.watch().map((rows) => rows.map(_mapPestTreatment).toList());
  }

  /// Watches all pest treatments newest first across every incident.
  Stream<List<PestTreatmentRecord>> watchAllTreatments() {
    final query = db.select(db.pestTreatments)
      ..orderBy([
        (t) => OrderingTerm.desc(t.treatedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    return query.watch().map((rows) => rows.map(_mapPestTreatment).toList());
  }

  /// Inserts a new treatment log entry for [incidentId] and returns its ID.
  Future<int> addTreatment({
    required int incidentId,
    DateTime? treatedAt,
    required String treatment,
    String? note,
  }) {
    return db.into(db.pestTreatments).insert(
          PestTreatmentsCompanion.insert(
            incidentId: incidentId,
            treatedAt: treatedAt ?? repositoryNow(),
            treatment: treatment.trim(),
            note: Value(nullIfBlank(note)),
          ),
        );
  }

  /// Deletes a single treatment log entry by its [treatmentId].
  Future<void> deleteTreatment(int treatmentId) {
    return (db.delete(db.pestTreatments)
          ..where((t) => t.id.equals(treatmentId)))
        .go();
  }
}

PestIncidentRecord _mapPestIncident(PestIncident row) => PestIncidentRecord(
      id: row.id,
      plantId: row.plantId,
      detectedAt: row.detectedAt,
      pestName: row.pestName,
      severity: PestSeverity.tryParse(row.severity) ?? PestSeverity.moderate,
      status: PestStatus.tryParse(row.status) ?? PestStatus.active,
      note: row.note,
      resolvedAt: row.resolvedAt,
    );

PestTreatmentRecord _mapPestTreatment(PestTreatment row) => PestTreatmentRecord(
      id: row.id,
      incidentId: row.incidentId,
      treatedAt: row.treatedAt,
      treatment: row.treatment,
      note: row.note,
    );
