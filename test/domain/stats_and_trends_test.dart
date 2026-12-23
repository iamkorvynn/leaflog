import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/measurement_trends.dart';
import 'package:leaflog/domain/logic/stats_calculator.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/plant_records.dart';

CareLogRecord _log(
  int id,
  DateTime at, {
  CareActionType action = CareActionType.water,
  bool skipped = false,
}) =>
    CareLogRecord(
      id: id,
      plantId: 1,
      actionType: action,
      performedAt: at,
      wasSkipped: skipped,
    );

GrowthNoteRecord _note(
  int id,
  DateTime at, {
  double? heightCm,
  int? leafCount,
  String? note,
}) =>
    GrowthNoteRecord(
      id: id,
      plantId: 1,
      recordedAt: at,
      heightCm: heightCm,
      leafCount: leafCount,
      note: note,
    );

void main() {
  final today = DateTime(2026, 12, 24);

  group('StatsCalculator.calculateStreaks', () {
    test('returns zeros for empty, skipped-only, or future logs', () {
      final empty = StatsCalculator.calculateStreaks(const [], now: today);
      expect(empty.currentStreakDays, 0);
      expect(empty.longestStreakDays, 0);
      expect(empty.activeDaysTotal, 0);

      final skipped = StatsCalculator.calculateStreaks(
        [_log(1, today, skipped: true)],
        now: today,
      );
      expect(skipped.currentStreakDays, 0);

      final future = StatsCalculator.calculateStreaks(
        [_log(1, DateTime(2026, 12, 28))],
        now: today,
      );
      expect(future.activeDaysTotal, 0);
    });

    test('counts consecutive streak ending today with duplicate logs same day', () {
      final logs = [
        _log(1, DateTime(2026, 12, 24, 9)),
        _log(2, DateTime(2026, 12, 24, 18)),
        _log(3, DateTime(2026, 12, 23)),
        _log(4, DateTime(2026, 12, 22)),
      ];
      final res = StatsCalculator.calculateStreaks(logs, now: today);
      expect(res.currentStreakDays, 3);
      expect(res.longestStreakDays, 3);
      expect(res.activeDaysTotal, 3);
    });

    test('preserves current streak when last log was yesterday', () {
      final logs = [
        _log(1, DateTime(2026, 12, 23)),
        _log(2, DateTime(2026, 12, 22)),
      ];
      final res = StatsCalculator.calculateStreaks(logs, now: today);
      expect(res.currentStreakDays, 2);
      expect(res.longestStreakDays, 2);
    });

    test('resets current streak when gap exceeds 1 day while keeping longest', () {
      final logs = [
        _log(1, DateTime(2026, 12, 10)),
        _log(2, DateTime(2026, 12, 11)),
        _log(3, DateTime(2026, 12, 12)),
        _log(4, DateTime(2026, 12, 13)),
        _log(5, DateTime(2026, 12, 21)),
      ];
      final res = StatsCalculator.calculateStreaks(logs, now: today);
      expect(res.currentStreakDays, 0);
      expect(res.longestStreakDays, 4);
      expect(res.activeDaysTotal, 5);
    });
  });

  group('StatsCalculator buckets & totals', () {
    test('calculateDailyBuckets returns oldest-first 7 day window and excludes skips', () {
      final logs = [
        _log(1, DateTime(2026, 12, 18), action: CareActionType.water),
        _log(2, DateTime(2026, 12, 24), action: CareActionType.mist),
        _log(3, DateTime(2026, 12, 24), action: CareActionType.water),
        _log(4, DateTime(2026, 12, 24), skipped: true),
        _log(5, DateTime(2026, 12, 17)), // outside 7d window
      ];
      final buckets = StatsCalculator.calculateDailyBuckets(logs, now: today);
      expect(buckets.length, 7);
      expect(buckets.first.date, DateTime(2026, 12, 18));
      expect(buckets.first.count, 1);
      expect(buckets.last.date, today);
      expect(buckets.last.count, 2);
      expect(buckets.last.countsByAction[CareActionType.mist], 1);
      expect(buckets.last.countsByAction[CareActionType.water], 1);
    });

    test('calculateDailyBuckets supports action filter and custom day count', () {
      final logs = [
        _log(1, today, action: CareActionType.water),
        _log(2, today, action: CareActionType.fertilize),
      ];
      final buckets = StatsCalculator.calculateDailyBuckets(
        logs,
        now: today,
        dayCount: 3,
        filterAction: CareActionType.fertilize,
      );
      expect(buckets.length, 3);
      expect(buckets.last.count, 1);
    });

    test('countByAction respects includeSkipped flag', () {
      final logs = [
        _log(1, today, action: CareActionType.water),
        _log(2, today, action: CareActionType.water, skipped: true),
        _log(3, today, action: CareActionType.prune),
      ];
      expect(StatsCalculator.countByAction(logs)[CareActionType.water], 1);
      expect(
        StatsCalculator.countByAction(logs, includeSkipped: true)[CareActionType.water],
        2,
      );
    });

    test('completedOnDay ignores skipped events', () {
      final logs = [
        _log(1, today),
        _log(2, today, skipped: true),
        _log(3, DateTime(2026, 12, 23)),
      ];
      expect(StatsCalculator.completedOnDay(logs, day: today), 1);
    });

    test('dailyCompletionRatio handles zero, partial, full, and negative inputs', () {
      expect(StatsCalculator.dailyCompletionRatio(doneToday: 0, dueRemaining: 0), 1.0);
      expect(StatsCalculator.dailyCompletionRatio(doneToday: 2, dueRemaining: 2), 0.5);
      expect(StatsCalculator.dailyCompletionRatio(doneToday: 3, dueRemaining: 0), 1.0);
      expect(StatsCalculator.dailyCompletionRatio(doneToday: -2, dueRemaining: 4), 0.0);
    });

    test('summarize aggregates totals, skipped, 7d, 30d, and action filter', () {
      final logs = [
        _log(1, today, action: CareActionType.water),
        _log(2, DateTime(2026, 12, 20), action: CareActionType.water),
        _log(3, DateTime(2026, 12, 1), action: CareActionType.water),
        _log(4, DateTime(2026, 10, 1), action: CareActionType.water),
        _log(5, today, action: CareActionType.water, skipped: true),
        _log(6, today, action: CareActionType.mist),
      ];
      final all = StatsCalculator.summarize(logs, now: today);
      expect(all.totalActions, 5);
      expect(all.skippedActions, 1);
      expect(all.actionsLast7Days, 3);
      expect(all.actionsLast30Days, 4);

      final waterOnly = StatsCalculator.summarize(
        logs,
        now: today,
        filterAction: CareActionType.water,
      );
      expect(waterOnly.totalActions, 4);
      expect(waterOnly.actionsLast7Days, 2);
    });
  });

  group('MeasurementTrends', () {
    test('returns insufficient trends for empty list', () {
      final summary = MeasurementTrends.summarize(const []);
      expect(summary.totalEntries, 0);
      expect(summary.heightTrend.direction, TrendDirection.insufficient);
      expect(summary.leafTrend.direction, TrendDirection.insufficient);
      expect(summary.lastRecordedAt, isNull);
    });

    test('single entry preserves latest/min/max with insufficient direction', () {
      final summary = MeasurementTrends.summarize([
        _note(1, DateTime(2026, 12, 1), heightCm: 18.0, leafCount: 6),
      ]);
      expect(summary.heightTrend.direction, TrendDirection.insufficient);
      expect(summary.heightTrend.latest, 18.0);
      expect(summary.leafTrend.latest, 6);
    });

    test('detects growing trend even when notes arrive unsorted', () {
      final summary = MeasurementTrends.summarize([
        _note(2, DateTime(2026, 12, 15), heightCm: 24.0, leafCount: 10),
        _note(1, DateTime(2026, 12, 1), heightCm: 20.0, leafCount: 6),
      ]);
      expect(summary.heightTrend.direction, TrendDirection.growing);
      expect(summary.heightTrend.delta, closeTo(4.0, 0.001));
      expect(summary.heightTrend.percentChange, closeTo(20.0, 0.001));
      expect(summary.heightTrend.ratePerWeek, closeTo(2.0, 0.001));
      expect(summary.leafTrend.direction, TrendDirection.growing);
      expect(summary.leafTrend.delta, closeTo(4.0, 0.001));
      expect(summary.lastRecordedAt, DateTime(2026, 12, 15));
    });

    test('detects steady and declining trends cleanly', () {
      final steady = MeasurementTrends.summarize([
        _note(1, DateTime(2026, 12, 1), heightCm: 15.0, leafCount: 5),
        _note(2, DateTime(2026, 12, 8), heightCm: 15.1, leafCount: 5),
      ]);
      expect(steady.heightTrend.direction, TrendDirection.steady);
      expect(steady.leafTrend.direction, TrendDirection.steady);

      final declining = MeasurementTrends.summarize([
        _note(1, DateTime(2026, 12, 1), heightCm: 30.0, leafCount: 8),
        _note(2, DateTime(2026, 12, 8), heightCm: 26.0, leafCount: 6),
      ]);
      expect(declining.heightTrend.direction, TrendDirection.declining);
      expect(declining.leafTrend.direction, TrendDirection.declining);
      expect(declining.heightTrend.delta, -4.0);
    });

    test('handles zero earliest leafCount without division-by-zero percentChange', () {
      final summary = MeasurementTrends.summarize([
        _note(1, DateTime(2026, 12, 1), leafCount: 0),
        _note(2, DateTime(2026, 12, 8), leafCount: 3),
      ]);
      expect(summary.leafTrend.percentChange, isNull);
      expect(summary.leafTrend.delta, 3);
    });

    test('TrendDirection labels are readable', () {
      for (final d in TrendDirection.values) {
        expect(d.label.isNotEmpty, isTrue);
      }
    });
  });
}
