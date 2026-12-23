import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/pest_logic.dart';
import 'package:leaflog/domain/models/pest_records.dart';

PestIncidentRecord _incident(
  int id, {
  int plantId = 1,
  required DateTime detectedAt,
  String pestName = 'Spider mites',
  PestSeverity severity = PestSeverity.moderate,
  PestStatus status = PestStatus.active,
  String? note,
  DateTime? resolvedAt,
}) {
  return PestIncidentRecord(
    id: id,
    plantId: plantId,
    detectedAt: detectedAt,
    pestName: pestName,
    severity: severity,
    status: status,
    note: note,
    resolvedAt: resolvedAt,
  );
}

PestTreatmentRecord _treatment(
  int id, {
  required int incidentId,
  required DateTime treatedAt,
  String treatment = 'Neem oil spray',
  String? note,
}) {
  return PestTreatmentRecord(
    id: id,
    incidentId: incidentId,
    treatedAt: treatedAt,
    treatment: treatment,
    note: note,
  );
}

void main() {
  final now = DateTime(2026, 12, 24, 9, 0);

  group('enums storageKey/label/tryParse', () {
    test('PestSeverity round-trips storage keys and rejects invalid values', () {
      for (final severity in PestSeverity.values) {
        expect(PestSeverity.tryParse(severity.storageKey), severity);
        expect(
          PestSeverity.tryParse('  ${severity.name.toUpperCase()}  '),
          severity,
        );
        expect(severity.label, isNotEmpty);
        expect(severity.defaultTreatmentIntervalDays, greaterThan(0));
      }
      expect(PestSeverity.tryParse('unknown'), isNull);
      expect(PestSeverity.tryParse(null), isNull);
    });

    test('PestStatus round-trips storage keys and exposes open/resolved flags', () {
      for (final status in PestStatus.values) {
        expect(PestStatus.tryParse(status.storageKey), status);
        expect(PestStatus.tryParse(' ${status.name.toUpperCase()} '), status);
        expect(status.label, isNotEmpty);
        expect(status.isOpen, !status.isResolved);
      }
      expect(PestStatus.resolved.isResolved, isTrue);
      expect(PestStatus.active.isOpen, isTrue);
      expect(PestStatus.tryParse('invalid'), isNull);
      expect(PestStatus.tryParse(null), isNull);
    });
  });

  group('daysOpen', () {
    test('computes open age from detectedAt to now and clamps future dates', () {
      final open = _incident(1, detectedAt: DateTime(2026, 12, 18, 20, 0));
      expect(PestLogic.daysOpen(open, now: now), 6);

      final today = _incident(2, detectedAt: DateTime(2026, 12, 24, 1, 0));
      expect(PestLogic.daysOpen(today, now: now), 0);

      final future = _incident(3, detectedAt: DateTime(2026, 12, 29));
      expect(PestLogic.daysOpen(future, now: now), 0);
    });

    test('uses resolvedAt when present instead of now', () {
      final resolved = _incident(
        1,
        detectedAt: DateTime(2026, 12, 1),
        status: PestStatus.resolved,
        resolvedAt: DateTime(2026, 12, 11),
      );
      expect(PestLogic.daysOpen(resolved, now: now), 10);
    });
  });

  group('nextTreatmentDue and isOverdueForTreatment', () {
    test('returns null and false for resolved incidents', () {
      final resolved = _incident(
        1,
        detectedAt: DateTime(2026, 12, 1),
        severity: PestSeverity.critical,
        status: PestStatus.resolved,
        resolvedAt: DateTime(2026, 12, 5),
      );
      expect(PestLogic.nextTreatmentDue(resolved, const []), isNull);
      expect(
        PestLogic.isOverdueForTreatment(resolved, const [], now: now),
        isFalse,
      );
    });

    test('anchors from detectedAt when untreated using severity cadence', () {
      final critical = _incident(
        1,
        detectedAt: DateTime(2026, 12, 22, 14, 0),
        severity: PestSeverity.critical,
      );
      expect(
        PestLogic.nextTreatmentDue(critical, const []),
        DateTime(2026, 12, 24),
      );
      expect(
        PestLogic.isOverdueForTreatment(critical, const [], now: now),
        isFalse,
      );

      final olderCritical = _incident(
        2,
        detectedAt: DateTime(2026, 12, 20),
        severity: PestSeverity.critical,
      );
      expect(
        PestLogic.nextTreatmentDue(olderCritical, const []),
        DateTime(2026, 12, 22),
      );
      expect(
        PestLogic.isOverdueForTreatment(olderCritical, const [], now: now),
        isTrue,
      );
    });

    test('anchors from latest matching treatment and supports custom interval', () {
      final incident = _incident(
        1,
        detectedAt: DateTime(2026, 12, 10),
        severity: PestSeverity.high, // default 3d
        status: PestStatus.treating,
      );
      final treatments = [
        _treatment(1, incidentId: 1, treatedAt: DateTime(2026, 12, 15)),
        _treatment(2, incidentId: 1, treatedAt: DateTime(2026, 12, 22)),
        // Unrelated incident treatment must be ignored
        _treatment(3, incidentId: 99, treatedAt: DateTime(2026, 12, 24)),
      ];

      expect(
        PestLogic.nextTreatmentDue(incident, treatments),
        DateTime(2026, 12, 25),
      );
      expect(
        PestLogic.isOverdueForTreatment(incident, treatments, now: now),
        isFalse,
      );
      expect(
        PestLogic.nextTreatmentDue(incident, treatments, intervalDays: 1),
        DateTime(2026, 12, 23),
      );
      expect(
        PestLogic.isOverdueForTreatment(
          incident,
          treatments,
          now: now,
          intervalDays: 1,
        ),
        isTrue,
      );
    });
  });

  group('summarizeIncidents', () {
    test('handles empty list with zeroes and null average resolution', () {
      final summary = PestLogic.summarizeIncidents(const [], now: now);
      expect(summary.totalCount, 0);
      expect(summary.openCount, 0);
      expect(summary.resolvedCount, 0);
      expect(summary.averageResolutionDays, isNull);
      for (final severity in PestSeverity.values) {
        expect(summary.bySeverity[severity], 0);
      }
    });

    test('aggregates counts, severity breakdown, and average resolution days', () {
      final incidents = [
        _incident(
          1,
          detectedAt: DateTime(2026, 12, 20),
          severity: PestSeverity.high,
          status: PestStatus.active,
        ),
        _incident(
          2,
          detectedAt: DateTime(2026, 12, 18),
          severity: PestSeverity.moderate,
          status: PestStatus.treating,
        ),
        _incident(
          3,
          detectedAt: DateTime(2026, 12, 10),
          severity: PestSeverity.high,
          status: PestStatus.resolved,
          resolvedAt: DateTime(2026, 12, 16), // 6 days
        ),
        _incident(
          4,
          detectedAt: DateTime(2026, 12, 1),
          severity: PestSeverity.low,
          status: PestStatus.resolved,
          resolvedAt: DateTime(2026, 12, 11), // 10 days
        ),
      ];

      final summary = PestLogic.summarizeIncidents(incidents, now: now);
      expect(summary.totalCount, 4);
      expect(summary.openCount, 2);
      expect(summary.resolvedCount, 2);
      expect(summary.bySeverity[PestSeverity.low], 1);
      expect(summary.bySeverity[PestSeverity.moderate], 1);
      expect(summary.bySeverity[PestSeverity.high], 2);
      expect(summary.bySeverity[PestSeverity.critical], 0);
      expect(summary.averageResolutionDays, 8.0);
    });
  });

  group('sortIncidents', () {
    test('orders open by severity then age before resolved newest first', () {
      final newerMod = _incident(
        1,
        detectedAt: DateTime(2026, 12, 22),
        severity: PestSeverity.moderate,
        status: PestStatus.active,
      );
      final olderMod = _incident(
        2,
        detectedAt: DateTime(2026, 12, 15),
        severity: PestSeverity.moderate,
        status: PestStatus.treating,
      );
      final critical = _incident(
        3,
        detectedAt: DateTime(2026, 12, 23),
        severity: PestSeverity.critical,
        status: PestStatus.active,
      );
      final olderResolved = _incident(
        4,
        detectedAt: DateTime(2026, 11, 1),
        severity: PestSeverity.critical,
        status: PestStatus.resolved,
        resolvedAt: DateTime(2026, 11, 5),
      );
      final newerResolved = _incident(
        5,
        detectedAt: DateTime(2026, 12, 1),
        severity: PestSeverity.low,
        status: PestStatus.resolved,
        resolvedAt: DateTime(2026, 12, 20),
      );

      final sorted = PestLogic.sortIncidents([
        olderResolved,
        newerMod,
        newerResolved,
        critical,
        olderMod,
      ]);

      expect(sorted.map((i) => i.id).toList(), [3, 2, 1, 5, 4]);
    });
  });

  group('recoveryProgress', () {
    test('increases monotonically with status and logged treatments', () {
      final active = _incident(
        1,
        detectedAt: now,
        status: PestStatus.active,
      );
      final treating = _incident(
        1,
        detectedAt: now,
        status: PestStatus.treating,
      );
      final monitoring = _incident(
        1,
        detectedAt: now,
        status: PestStatus.monitoring,
      );
      final resolved = _incident(
        1,
        detectedAt: now,
        status: PestStatus.resolved,
        resolvedAt: now,
      );

      final pActive = PestLogic.recoveryProgress(active);
      final pTreating = PestLogic.recoveryProgress(treating);
      final pMonitoring = PestLogic.recoveryProgress(monitoring);
      final pResolved = PestLogic.recoveryProgress(resolved);

      expect(pActive, lessThan(pTreating));
      expect(pTreating, lessThan(pMonitoring));
      expect(pMonitoring, lessThan(pResolved));
      expect(pResolved, 1.0);

      final treatedBoosted = PestLogic.recoveryProgress(
        treating,
        treatments: [
          _treatment(1, incidentId: 1, treatedAt: now),
          _treatment(2, incidentId: 1, treatedAt: now),
        ],
      );
      expect(treatedBoosted, greaterThan(pTreating));
      expect(treatedBoosted, lessThan(pMonitoring));

      final manyTreatments = PestLogic.recoveryProgress(
        monitoring,
        treatments: [
          for (var i = 1; i <= 10; i++)
            _treatment(i, incidentId: 1, treatedAt: now),
        ],
      );
      expect(manyTreatments, lessThanOrEqualTo(0.96));
    });
  });
}
