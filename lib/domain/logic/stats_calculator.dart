import '../models/care_action.dart';
import '../models/plant_records.dart';
import 'date_utils.dart';

/// Daily aggregate used for bar charts.
class DailyCareBucket {
  const DailyCareBucket({
    required this.date,
    required this.count,
    required this.countsByAction,
  });

  final DateTime date;
  final int count;
  final Map<CareActionType, int> countsByAction;
}

/// Streak summary computed from non-skipped care logs.
class StreakSummary {
  const StreakSummary({
    required this.currentStreakDays,
    required this.longestStreakDays,
    required this.activeDaysTotal,
  });

  final int currentStreakDays;
  final int longestStreakDays;
  final int activeDaysTotal;
}

/// Overall care statistics snapshot.
class CareStatsSummary {
  const CareStatsSummary({
    required this.totalActions,
    required this.skippedActions,
    required this.actionsLast7Days,
    required this.actionsLast30Days,
    required this.countsByAction,
    required this.weeklyBuckets,
    required this.streaks,
  });

  final int totalActions;
  final int skippedActions;
  final int actionsLast7Days;
  final int actionsLast30Days;
  final Map<CareActionType, int> countsByAction;
  final List<DailyCareBucket> weeklyBuckets;
  final StreakSummary streaks;
}

/// Pure statistics calculations over care log records.
abstract final class StatsCalculator {
  /// Computes current and longest consecutive care streaks ending on [now]
  /// (or yesterday, if nothing has been logged today yet).
  static StreakSummary calculateStreaks(
    List<CareLogRecord> logs, {
    required DateTime now,
  }) {
    final activeDates = <DateTime>{};
    for (final log in logs) {
      if (log.wasSkipped) continue;
      final d = LeafDateUtils.startOfDay(log.performedAt);
      if (!d.isAfter(LeafDateUtils.startOfDay(now))) {
        activeDates.add(d);
      }
    }

    if (activeDates.isEmpty) {
      return const StreakSummary(
        currentStreakDays: 0,
        longestStreakDays: 0,
        activeDaysTotal: 0,
      );
    }

    final sorted = activeDates.toList()..sort();

    // Longest streak across all history.
    var longest = 1;
    var running = 1;
    for (var i = 1; i < sorted.length; i++) {
      final gap = LeafDateUtils.daysBetween(sorted[i - 1], sorted[i]);
      if (gap == 1) {
        running++;
        if (running > longest) longest = running;
      } else if (gap > 1) {
        running = 1;
      }
    }

    // Current streak: start at today if logged, otherwise yesterday.
    final today = LeafDateUtils.startOfDay(now);
    final yesterday = LeafDateUtils.addDays(today, -1);
    DateTime? cursor;
    if (activeDates.contains(today)) {
      cursor = today;
    } else if (activeDates.contains(yesterday)) {
      cursor = yesterday;
    }

    var current = 0;
    if (cursor != null) {
      while (activeDates.contains(cursor)) {
        current++;
        cursor = LeafDateUtils.addDays(cursor!, -1);
      }
    }

    return StreakSummary(
      currentStreakDays: current,
      longestStreakDays: longest,
      activeDaysTotal: activeDates.length,
    );
  }

  /// Generates [dayCount] daily buckets ending on [now], oldest first.
  static List<DailyCareBucket> calculateDailyBuckets(
    List<CareLogRecord> logs, {
    required DateTime now,
    int dayCount = 7,
    CareActionType? filterAction,
  }) {
    final safeDays = dayCount < 1 ? 1 : dayCount;
    final today = LeafDateUtils.startOfDay(now);
    final buckets = <DailyCareBucket>[];

    for (var offset = safeDays - 1; offset >= 0; offset--) {
      final day = LeafDateUtils.addDays(today, -offset);
      final byAction = <CareActionType, int>{};
      var total = 0;

      for (final log in logs) {
        if (log.wasSkipped) continue;
        if (filterAction != null && log.actionType != filterAction) continue;
        if (LeafDateUtils.isSameDay(log.performedAt, day)) {
          total++;
          byAction[log.actionType] = (byAction[log.actionType] ?? 0) + 1;
        }
      }

      buckets.add(DailyCareBucket(
        date: day,
        count: total,
        countsByAction: byAction,
      ));
    }

    return buckets;
  }

  /// Counts completed (non-skipped) logs grouped by action type.
  static Map<CareActionType, int> countByAction(
    List<CareLogRecord> logs, {
    bool includeSkipped = false,
  }) {
    final map = <CareActionType, int>{};
    for (final log in logs) {
      if (!includeSkipped && log.wasSkipped) continue;
      map[log.actionType] = (map[log.actionType] ?? 0) + 1;
    }
    return map;
  }

  /// Counts completed (non-skipped) logs performed on calendar day [day].
  static int completedOnDay(
    List<CareLogRecord> logs, {
    required DateTime day,
  }) {
    var count = 0;
    for (final log in logs) {
      if (log.wasSkipped) continue;
      if (LeafDateUtils.isSameDay(log.performedAt, day)) {
        count++;
      }
    }
    return count;
  }

  /// Computes progress ratio (0.0..1.0) for today's checklist.
  /// When [dueRemaining] and [doneToday] are both 0, returns 1.0 (all done).
  static double dailyCompletionRatio({
    required int doneToday,
    required int dueRemaining,
  }) {
    final safeDone = doneToday < 0 ? 0 : doneToday;
    final safeRemaining = dueRemaining < 0 ? 0 : dueRemaining;
    final total = safeDone + safeRemaining;
    if (total == 0) return 1.0;
    return (safeDone / total).clamp(0.0, 1.0);
  }

  /// Computes a full summary snapshot for the Stats screen.
  static CareStatsSummary summarize(
    List<CareLogRecord> logs, {
    required DateTime now,
    CareActionType? filterAction,
  }) {
    final filtered = filterAction == null
        ? logs
        : logs.where((l) => l.actionType == filterAction).toList();
    final today = LeafDateUtils.startOfDay(now);
    final start7 = LeafDateUtils.addDays(today, -6);
    final start30 = LeafDateUtils.addDays(today, -29);

    var completed = 0;
    var skipped = 0;
    var last7 = 0;
    var last30 = 0;

    for (final log in filtered) {
      if (log.wasSkipped) {
        skipped++;
        continue;
      }
      completed++;
      final day = LeafDateUtils.startOfDay(log.performedAt);
      if (!day.isBefore(start7) && !day.isAfter(today)) {
        last7++;
      }
      if (!day.isBefore(start30) && !day.isAfter(today)) {
        last30++;
      }
    }

    return CareStatsSummary(
      totalActions: completed,
      skippedActions: skipped,
      actionsLast7Days: last7,
      actionsLast30Days: last30,
      countsByAction: countByAction(filtered),
      weeklyBuckets: calculateDailyBuckets(
        filtered,
        now: now,
        dayCount: 7,
      ),
      streaks: calculateStreaks(filtered, now: now),
    );
  }
}
