import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/health_logic.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/health_records.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';

HealthSnapshotRecord _snap(
  int id,
  int score,
  DateTime recordedAt, {
  int plantId = 1,
  String? note,
}) {
  return HealthSnapshotRecord(
    id: id,
    plantId: plantId,
    recordedAt: recordedAt,
    scorePercent: score,
    note: note,
  );
}

void main() {
  final now = DateTime(2026, 12, 24, 9, 0);

  group('clampScore and gradeForScore', () {
    test('clampScore keeps scores within 0..100', () {
      expect(HealthLogic.clampScore(-25), 0);
      expect(HealthLogic.clampScore(0), 0);
      expect(HealthLogic.clampScore(64), 64);
      expect(HealthLogic.clampScore(100), 100);
      expect(HealthLogic.clampScore(140), 100);
    });

    test('gradeForScore maps every boundary accurately', () {
      expect(HealthLogic.gradeForScore(-5), HealthGrade.critical);
      expect(HealthLogic.gradeForScore(0), HealthGrade.critical);
      expect(HealthLogic.gradeForScore(29), HealthGrade.critical);
      expect(HealthLogic.gradeForScore(30), HealthGrade.struggling);
      expect(HealthLogic.gradeForScore(49), HealthGrade.struggling);
      expect(HealthLogic.gradeForScore(50), HealthGrade.watch);
      expect(HealthLogic.gradeForScore(69), HealthGrade.watch);
      expect(HealthLogic.gradeForScore(70), HealthGrade.healthy);
      expect(HealthLogic.gradeForScore(84), HealthGrade.healthy);
      expect(HealthLogic.gradeForScore(85), HealthGrade.thriving);
      expect(HealthLogic.gradeForScore(100), HealthGrade.thriving);
      expect(HealthLogic.gradeForScore(120), HealthGrade.thriving);
    });

    test('HealthGrade storageKey/tryParse round-trips and rejects unknowns', () {
      for (final grade in HealthGrade.values) {
        expect(HealthGrade.tryParse(grade.storageKey), grade);
        expect(HealthGrade.tryParse('  ${grade.name.toUpperCase()}  '), grade);
        expect(grade.label, isNotEmpty);
        expect(grade.description, isNotEmpty);
      }
      expect(HealthGrade.tryParse('unknown'), isNull);
      expect(HealthGrade.tryParse(null), isNull);
    });
  });

  group('scoreFromSummary', () {
    test('converts normalized healthScore to clamped percent', () {
      PlantWithSummary makeSummary(double healthScore) {
        final plant = PlantRecord(
          id: 1,
          name: 'Fern',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 7,
          createdAt: now,
          updatedAt: now,
        );
        return PlantWithSummary(
          plant: plant,
          schedules: const [],
          primaryStatus: DueStatus.upcoming,
          nextWaterDue: now,
          healthScore: healthScore,
          overdueCount: 0,
          dueTodayCount: 0,
        );
      }

      expect(HealthLogic.scoreFromSummary(makeSummary(0.846)), 85);
      expect(HealthLogic.scoreFromSummary(makeSummary(0.0)), 0);
      expect(HealthLogic.scoreFromSummary(makeSummary(1.0)), 100);
      expect(HealthLogic.scoreFromSummary(makeSummary(-0.2)), 0);
      expect(HealthLogic.scoreFromSummary(makeSummary(1.5)), 100);
    });
  });

  group('trend calculations', () {
    test('returns null when fewer than two snapshots exist', () {
      expect(HealthLogic.trend(const []), isNull);
      expect(HealthLogic.trend([_snap(1, 78, now)]), isNull);
    });

    test('applies 2-point deadband and sorts chronologically', () {
      final flatUp = [
        _snap(2, 72, DateTime(2026, 12, 20)),
        _snap(1, 70, DateTime(2026, 12, 10)),
      ];
      final flatUpTrend = HealthLogic.trend(flatUp)!;
      expect(flatUpTrend.direction, HealthTrendDirection.flat);
      expect(flatUpTrend.delta, 2);
      expect(flatUpTrend.previousScore, 70);
      expect(flatUpTrend.latestScore, 72);

      final flatDown = [
        _snap(1, 70, DateTime(2026, 12, 10)),
        _snap(2, 68, DateTime(2026, 12, 20)),
      ];
      expect(HealthLogic.trend(flatDown)!.direction, HealthTrendDirection.flat);
      expect(HealthLogic.trend(flatDown)!.delta, -2);

      final up = [
        _snap(1, 70, DateTime(2026, 12, 10)),
        _snap(2, 73, DateTime(2026, 12, 20)),
      ];
      final upTrend = HealthLogic.trend(up)!;
      expect(upTrend.direction, HealthTrendDirection.up);
      expect(upTrend.delta, 3);

      final down = [
        _snap(1, 80, DateTime(2026, 12, 10)),
        _snap(2, 77, DateTime(2026, 12, 20)),
      ];
      final downTrend = HealthLogic.trend(down)!;
      expect(downTrend.direction, HealthTrendDirection.down);
      expect(downTrend.delta, -3);
    });

    test('breaks same-day ties by ascending id', () {
      final sameDay = DateTime(2026, 12, 20, 8, 0);
      final list = [
        _snap(5, 90, sameDay),
        _snap(2, 60, sameDay),
      ];
      final t = HealthLogic.trend(list)!;
      expect(t.previousScore, 60);
      expect(t.latestScore, 90);
      expect(t.delta, 30);
      expect(t.direction, HealthTrendDirection.up);
    });
  });

  group('aggregates and movingAverage', () {
    test('averageScore, bestScore, worstScore handle empty and clamped values', () {
      expect(HealthLogic.averageScore(const []), isNull);
      expect(HealthLogic.bestScore(const []), isNull);
      expect(HealthLogic.worstScore(const []), isNull);

      final list = [
        _snap(1, -10, DateTime(2026, 12, 1)), // clamped to 0
        _snap(2, 50, DateTime(2026, 12, 5)),
        _snap(3, 125, DateTime(2026, 12, 10)), // clamped to 100
      ];
      expect(HealthLogic.averageScore(list), 50.0);
      expect(HealthLogic.bestScore(list), 100);
      expect(HealthLogic.worstScore(list), 0);
    });

    test('movingAverage handles window bounds and empty lists', () {
      expect(HealthLogic.movingAverage(const []), isNull);
      final list = [
        _snap(1, 40, DateTime(2026, 12, 1)),
        _snap(2, 60, DateTime(2026, 12, 5)),
        _snap(3, 80, DateTime(2026, 12, 10)),
        _snap(4, 100, DateTime(2026, 12, 15)),
      ];
      expect(HealthLogic.movingAverage(list, window: 0), isNull);
      expect(HealthLogic.movingAverage(list, window: 2), 90.0);
      expect(HealthLogic.movingAverage(list, window: 3), 80.0);
      expect(HealthLogic.movingAverage(list, window: 10), 70.0);
    });
  });

  group('daysSinceLastSnapshot, needsSnapshot, and summarize', () {
    test('stale threshold is strictly greater than 14 days', () {
      expect(HealthLogic.daysSinceLastSnapshot(const [], now: now), isNull);
      expect(HealthLogic.needsSnapshot(const [], now: now), isTrue);

      final todaySnap = [_snap(1, 80, DateTime(2026, 12, 24, 18, 0))];
      expect(HealthLogic.daysSinceLastSnapshot(todaySnap, now: now), 0);
      expect(HealthLogic.needsSnapshot(todaySnap, now: now), isFalse);

      final futureSnap = [_snap(1, 80, DateTime(2026, 12, 27))];
      expect(HealthLogic.daysSinceLastSnapshot(futureSnap, now: now), 0);
      expect(HealthLogic.needsSnapshot(futureSnap, now: now), isFalse);

      final exact14 = [_snap(1, 80, DateTime(2026, 12, 10))];
      expect(HealthLogic.daysSinceLastSnapshot(exact14, now: now), 14);
      expect(HealthLogic.needsSnapshot(exact14, now: now), isFalse);

      final day15 = [_snap(1, 80, DateTime(2026, 12, 9))];
      expect(HealthLogic.daysSinceLastSnapshot(day15, now: now), 15);
      expect(HealthLogic.needsSnapshot(day15, now: now), isTrue);
    });

    test('summarize returns complete overview for empty and populated lists', () {
      final empty = HealthLogic.summarize(const [], now: now);
      expect(empty.count, 0);
      expect(empty.averageScore, isNull);
      expect(empty.latest, isNull);
      expect(empty.bestScore, isNull);
      expect(empty.worstScore, isNull);
      expect(empty.trend, isNull);
      expect(empty.grade, isNull);
      expect(empty.daysSinceLastSnapshot, isNull);
      expect(empty.needsSnapshot, isTrue);

      final list = [
        _snap(1, 60, DateTime(2026, 12, 1)),
        _snap(2, 92, DateTime(2026, 12, 22), note: 'Fresh growth'),
        _snap(3, 76, DateTime(2026, 12, 12)),
      ];
      final summary = HealthLogic.summarize(list, now: now);
      expect(summary.count, 3);
      expect(summary.averageScore, 76.0);
      expect(summary.bestScore, 92);
      expect(summary.worstScore, 60);
      expect(summary.latest?.id, 2);
      expect(summary.grade, HealthGrade.thriving);
      expect(summary.trend?.direction, HealthTrendDirection.up);
      expect(summary.trend?.delta, 16);
      expect(summary.daysSinceLastSnapshot, 2);
      expect(summary.needsSnapshot, isFalse);
    });
  });
}
