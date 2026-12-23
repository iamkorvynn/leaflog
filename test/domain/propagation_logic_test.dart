import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/propagation_logic.dart';
import 'package:leaflog/domain/models/propagation_records.dart';

void main() {
  final now = DateTime(2026, 12, 24, 9, 0);

  PropagationRecord makeRecord({
    int id = 1,
    int? parentPlantId,
    PropagationMethod method = PropagationMethod.water,
    DateTime? startedAt,
    PropagationStatus status = PropagationStatus.started,
    DateTime? rootedAt,
    DateTime? pottedAt,
    String? note,
  }) {
    return PropagationRecord(
      id: id,
      parentPlantId: parentPlantId,
      method: method,
      startedAt: startedAt ?? DateTime(2026, 12, 10),
      status: status,
      rootedAt: rootedAt,
      pottedAt: pottedAt,
      note: note,
    );
  }

  test('enums round-trip storageKey and tryParse handles invalid input', () {
    for (final method in PropagationMethod.values) {
      expect(PropagationMethod.tryParse(method.storageKey), method);
      expect(
        PropagationMethod.tryParse('  ${method.storageKey.toUpperCase()}  '),
        method,
      );
    }
    expect(PropagationMethod.tryParse('unknown'), isNull);
    expect(PropagationMethod.tryParse(null), isNull);

    for (final status in PropagationStatus.values) {
      expect(PropagationStatus.tryParse(status.storageKey), status);
      expect(
        PropagationStatus.tryParse('  ${status.storageKey.toUpperCase()}  '),
        status,
      );
    }
    expect(PropagationStatus.tryParse('invalid'), isNull);
    expect(PropagationStatus.tryParse(null), isNull);
  });

  test('daysSinceStart computes whole calendar days and clamps negative values', () {
    final earlier = makeRecord(startedAt: DateTime(2026, 12, 14, 23, 0));
    final sameDay = makeRecord(startedAt: DateTime(2026, 12, 24, 18, 0));
    final future = makeRecord(startedAt: DateTime(2026, 12, 30, 8, 0));

    expect(PropagationLogic.daysSinceStart(earlier, now: now), 10);
    expect(PropagationLogic.daysSinceStart(sameDay, now: now), 0);
    expect(PropagationLogic.daysSinceStart(future, now: now), 0);
  });

  test('expectedRootingDays returns positive estimate for every method', () {
    expect(PropagationLogic.expectedRootingDays(PropagationMethod.division), 7);
    expect(PropagationLogic.expectedRootingDays(PropagationMethod.water), 14);
    expect(
      PropagationLogic.expectedRootingDays(PropagationMethod.stemCutting),
      18,
    );
    expect(PropagationLogic.expectedRootingDays(PropagationMethod.soil), 21);
    expect(
      PropagationLogic.expectedRootingDays(PropagationMethod.leafCutting),
      28,
    );
    expect(
      PropagationLogic.expectedRootingDays(PropagationMethod.airLayering),
      42,
    );
  });

  test('isOverdueToRoot flags only active unrooted entries past expected days', () {
    final exactBoundary = makeRecord(
      method: PropagationMethod.water, // 14d
      startedAt: DateTime(2026, 12, 10),
      status: PropagationStatus.started,
    );
    final oneDayOver = makeRecord(
      method: PropagationMethod.water, // 14d
      startedAt: DateTime(2026, 12, 9),
      status: PropagationStatus.rooting,
    );
    final rootedLate = makeRecord(
      method: PropagationMethod.water,
      startedAt: DateTime(2026, 11, 1),
      status: PropagationStatus.rooted,
      rootedAt: DateTime(2026, 12, 1),
    );
    final failedLate = makeRecord(
      method: PropagationMethod.water,
      startedAt: DateTime(2026, 11, 1),
      status: PropagationStatus.failed,
    );

    expect(PropagationLogic.isOverdueToRoot(exactBoundary, now: now), isFalse);
    expect(PropagationLogic.isOverdueToRoot(oneDayOver, now: now), isTrue);
    expect(PropagationLogic.isOverdueToRoot(rootedLate, now: now), isFalse);
    expect(PropagationLogic.isOverdueToRoot(failedLate, now: now), isFalse);
  });

  test('successRate ignores active records and returns null with no outcomes', () {
    final onlyActive = [
      makeRecord(id: 1, status: PropagationStatus.started),
      makeRecord(id: 2, status: PropagationStatus.rooting),
    ];
    expect(PropagationLogic.successRate(onlyActive), isNull);
    expect(PropagationLogic.successRate(const []), isNull);

    final mixed = [
      makeRecord(id: 1, status: PropagationStatus.started),
      makeRecord(id: 2, status: PropagationStatus.rooted),
      makeRecord(id: 3, status: PropagationStatus.potted),
      makeRecord(id: 4, status: PropagationStatus.potted),
      makeRecord(id: 5, status: PropagationStatus.failed),
    ];
    expect(PropagationLogic.successRate(mixed), closeTo(0.75, 0.0001));
  });

  test('averageDaysToRoot averages only records carrying rootedAt', () {
    expect(PropagationLogic.averageDaysToRoot(const []), isNull);

    final records = [
      makeRecord(
        id: 1,
        startedAt: DateTime(2026, 12, 1),
        status: PropagationStatus.started,
      ),
      makeRecord(
        id: 2,
        startedAt: DateTime(2026, 12, 1),
        rootedAt: DateTime(2026, 12, 11), // 10 days
        status: PropagationStatus.rooted,
      ),
      makeRecord(
        id: 3,
        startedAt: DateTime(2026, 12, 1),
        rootedAt: DateTime(2026, 12, 21), // 20 days
        status: PropagationStatus.potted,
        pottedAt: DateTime(2026, 12, 23),
      ),
    ];
    expect(PropagationLogic.averageDaysToRoot(records), closeTo(15.0, 0.0001));
  });

  test('statusProgress increases monotonically and failed returns zero', () {
    expect(PropagationLogic.statusProgress(PropagationStatus.failed), 0.0);
    expect(
      PropagationLogic.statusProgress(PropagationStatus.started),
      lessThan(PropagationLogic.statusProgress(PropagationStatus.rooting)),
    );
    expect(
      PropagationLogic.statusProgress(PropagationStatus.rooting),
      lessThan(PropagationLogic.statusProgress(PropagationStatus.rooted)),
    );
    expect(
      PropagationLogic.statusProgress(PropagationStatus.rooted),
      lessThan(PropagationLogic.statusProgress(PropagationStatus.potted)),
    );
    expect(PropagationLogic.statusProgress(PropagationStatus.potted), 1.0);
  });

  test('nextMilestone describes remaining window, overdue, ready, potted, failed', () {
    final activeLeft = makeRecord(
      method: PropagationMethod.water,
      startedAt: DateTime(2026, 12, 14), // 10d elapsed, 4d left
      status: PropagationStatus.started,
    );
    final overdueRooting = makeRecord(
      method: PropagationMethod.division, // 7d
      startedAt: DateTime(2026, 12, 14), // 10d elapsed, 3d over
      status: PropagationStatus.rooting,
    );
    final rooted = makeRecord(
      status: PropagationStatus.rooted,
      rootedAt: DateTime(2026, 12, 20),
    );
    final potted = makeRecord(
      status: PropagationStatus.potted,
      rootedAt: DateTime(2026, 12, 18),
      pottedAt: DateTime(2026, 12, 22),
    );
    final failed = makeRecord(status: PropagationStatus.failed);

    expect(
      PropagationLogic.nextMilestone(activeLeft, now: now),
      contains('4 days left'),
    );
    expect(
      PropagationLogic.nextMilestone(overdueRooting, now: now),
      contains('overdue by 3 days'),
    );
    expect(
      PropagationLogic.nextMilestone(rooted, now: now),
      'Ready to pot into soil',
    );
    expect(
      PropagationLogic.nextMilestone(potted, now: now),
      'Potted on 22 Dec',
    );
    expect(
      PropagationLogic.nextMilestone(failed, now: now),
      contains('Did not root'),
    );
  });

  test('summarize aggregates counts, overdue, rates, and maps accurately', () {
    final records = [
      makeRecord(
        id: 1,
        method: PropagationMethod.water,
        startedAt: DateTime(2026, 12, 1), // overdue (23 > 14)
        status: PropagationStatus.rooting,
      ),
      makeRecord(
        id: 2,
        method: PropagationMethod.soil,
        startedAt: DateTime(2026, 12, 20), // active, not overdue
        status: PropagationStatus.started,
      ),
      makeRecord(
        id: 3,
        method: PropagationMethod.water,
        startedAt: DateTime(2026, 12, 1),
        rootedAt: DateTime(2026, 12, 15), // 14d
        status: PropagationStatus.rooted,
      ),
      makeRecord(
        id: 4,
        method: PropagationMethod.division,
        startedAt: DateTime(2026, 12, 1),
        rootedAt: DateTime(2026, 12, 7), // 6d
        pottedAt: DateTime(2026, 12, 12),
        status: PropagationStatus.potted,
      ),
      makeRecord(
        id: 5,
        method: PropagationMethod.leafCutting,
        startedAt: DateTime(2026, 11, 20),
        status: PropagationStatus.failed,
      ),
    ];

    final summary = PropagationLogic.summarize(records, now: now);
    expect(summary.totalCount, 5);
    expect(summary.activeCount, 2);
    expect(summary.rootedCount, 1);
    expect(summary.pottedCount, 1);
    expect(summary.failedCount, 1);
    expect(summary.overdueCount, 1);
    expect(summary.successRate, closeTo(2 / 3, 0.0001));
    expect(summary.averageDaysToRoot, closeTo(10.0, 0.0001));
    expect(summary.byMethod[PropagationMethod.water], 2);
    expect(summary.byMethod[PropagationMethod.airLayering], 0);
    expect(summary.byStatus[PropagationStatus.potted], 1);
  });

  test('sortPropagations puts overdue active first and failed last', () {
    final failed = makeRecord(
      id: 1,
      startedAt: DateTime(2026, 12, 23),
      status: PropagationStatus.failed,
    );
    final potted = makeRecord(
      id: 2,
      startedAt: DateTime(2026, 12, 10),
      rootedAt: DateTime(2026, 12, 15),
      pottedAt: DateTime(2026, 12, 20),
      status: PropagationStatus.potted,
    );
    final rooted = makeRecord(
      id: 3,
      startedAt: DateTime(2026, 12, 8),
      rootedAt: DateTime(2026, 12, 19),
      status: PropagationStatus.rooted,
    );
    final freshActive = makeRecord(
      id: 4,
      method: PropagationMethod.water,
      startedAt: DateTime(2026, 12, 20),
      status: PropagationStatus.started,
    );
    final overdueActive = makeRecord(
      id: 5,
      method: PropagationMethod.water,
      startedAt: DateTime(2026, 12, 1),
      status: PropagationStatus.rooting,
    );

    final sorted = PropagationLogic.sortPropagations(
      [failed, potted, freshActive, rooted, overdueActive],
      now: now,
    );
    expect(sorted.map((r) => r.id).toList(), [5, 4, 3, 2, 1]);
  });
}
