import '../models/care_action.dart';
import '../models/due_status.dart';
import '../models/plant_records.dart';
import 'date_utils.dart';

/// Result of advancing a schedule after completing or skipping a care action.
class ScheduleAdvanceResult {
  const ScheduleAdvanceResult({
    required this.nextDueAt,
    required this.lastCompletedAt,
    required this.previousDueAt,
    required this.previousLastCompletedAt,
  });

  final DateTime nextDueAt;
  final DateTime? lastCompletedAt;
  final DateTime previousDueAt;
  final DateTime? previousLastCompletedAt;
}

/// Pure calculations for care scheduling, due statuses, snoozing, and health.
abstract final class ScheduleCalculator {
  /// Computes the next due date given a base completion/start date and interval.
  static DateTime computeNextDue({
    required DateTime fromDate,
    required int intervalDays,
  }) {
    final safeInterval = intervalDays < 1 ? 1 : intervalDays;
    return LeafDateUtils.addDays(fromDate, safeInterval);
  }

  /// Returns the effective due date, honoring snooze when snoozed later.
  static DateTime effectiveDueDate(CareScheduleRecord schedule) {
    final baseDue = LeafDateUtils.startOfDay(schedule.nextDueAt);
    final snoozed = schedule.snoozedUntil;
    if (snoozed == null) return baseDue;
    final snoozedDay = LeafDateUtils.startOfDay(snoozed);
    return snoozedDay.isAfter(baseDue) ? snoozedDay : baseDue;
  }

  /// Evaluates the due status of a schedule on calendar day [now].
  static DueStatus computeDueStatus(
    CareScheduleRecord schedule, {
    required DateTime now,
    int dueSoonWindowDays = 2,
  }) {
    if (!schedule.isEnabled) return DueStatus.disabled;

    final today = LeafDateUtils.startOfDay(now);
    final baseDue = LeafDateUtils.startOfDay(schedule.nextDueAt);
    final snoozed = schedule.snoozedUntil;

    if (snoozed != null) {
      final snoozedDay = LeafDateUtils.startOfDay(snoozed);
      if (snoozedDay.isAfter(today)) {
        return DueStatus.snoozed;
      }
      if (LeafDateUtils.isSameDay(snoozedDay, today)) {
        return DueStatus.dueToday;
      }
      return DueStatus.overdue;
    }

    final diff = LeafDateUtils.daysBetween(today, baseDue);
    if (diff < 0) return DueStatus.overdue;
    if (diff == 0) return DueStatus.dueToday;
    if (diff <= dueSoonWindowDays) return DueStatus.dueSoon;
    return DueStatus.upcoming;
  }

  /// Whole calendar days overdue (0 when due today or in the future).
  static int overdueDays(
    CareScheduleRecord schedule, {
    required DateTime now,
  }) {
    if (!schedule.isEnabled) return 0;
    final effective = effectiveDueDate(schedule);
    final diff = LeafDateUtils.daysBetween(effective, now);
    return diff > 0 ? diff : 0;
  }

  /// Signed days until effective due date (negative when overdue).
  static int daysUntilDue(
    CareScheduleRecord schedule, {
    required DateTime now,
  }) {
    final effective = effectiveDueDate(schedule);
    return LeafDateUtils.daysBetween(now, effective);
  }

  /// Builds a [ScheduledTask] combining plant, schedule, and calculated timing.
  static ScheduledTask evaluateTask(
    PlantRecord plant,
    CareScheduleRecord schedule, {
    required DateTime now,
    int dueSoonWindowDays = 2,
  }) {
    final status = computeDueStatus(
      schedule,
      now: now,
      dueSoonWindowDays: dueSoonWindowDays,
    );
    return ScheduledTask(
      plant: plant,
      schedule: schedule,
      status: status,
      effectiveDueDate: effectiveDueDate(schedule),
      overdueDays: overdueDays(schedule, now: now),
      daysUntilDue: daysUntilDue(schedule, now: now),
    );
  }

  /// Advances a schedule when the user completes an action at [performedAt].
  static ScheduleAdvanceResult advanceAfterCompletion(
    CareScheduleRecord schedule, {
    required DateTime performedAt,
  }) {
    final day = LeafDateUtils.startOfDay(performedAt);
    final nextDue = computeNextDue(
      fromDate: day,
      intervalDays: schedule.intervalDays,
    );
    return ScheduleAdvanceResult(
      nextDueAt: nextDue,
      lastCompletedAt: performedAt,
      previousDueAt: schedule.nextDueAt,
      previousLastCompletedAt: schedule.lastCompletedAt,
    );
  }

  /// Advances a schedule when the user explicitly skips it.
  /// Preserves [lastCompletedAt] so history distinguishes skip vs completion.
  static ScheduleAdvanceResult advanceAfterSkip(
    CareScheduleRecord schedule, {
    required DateTime skippedAt,
  }) {
    final day = LeafDateUtils.startOfDay(skippedAt);
    final nextDue = computeNextDue(
      fromDate: day,
      intervalDays: schedule.intervalDays,
    );
    return ScheduleAdvanceResult(
      nextDueAt: nextDue,
      lastCompletedAt: schedule.lastCompletedAt,
      previousDueAt: schedule.nextDueAt,
      previousLastCompletedAt: schedule.lastCompletedAt,
    );
  }

  /// Computes a snooze target date relative to [now].
  static DateTime computeSnoozeUntil({
    required DateTime now,
    required int days,
  }) {
    final safeDays = days < 1 ? 1 : days;
    return LeafDateUtils.addDays(now, safeDays);
  }

  /// Recalculates a schedule's next due date when its interval changes.
  static DateTime recalculateForNewInterval({
    required DateTime? lastCompletedAt,
    required DateTime fallbackFromDate,
    required int newIntervalDays,
  }) {
    final anchor = lastCompletedAt ?? fallbackFromDate;
    return computeNextDue(fromDate: anchor, intervalDays: newIntervalDays);
  }

  /// Computes an adherence/health score between 0.0 and 1.0 for a plant's
  /// enabled schedules. Penalizes overdue schedules proportionally to how many
  /// days overdue they are relative to their interval.
  static double computeHealthScore(
    List<CareScheduleRecord> schedules, {
    required DateTime now,
  }) {
    final enabled = schedules.where((s) => s.isEnabled).toList();
    if (enabled.isEmpty) return 1.0;

    var totalScore = 0.0;
    for (final schedule in enabled) {
      final status = computeDueStatus(schedule, now: now);
      switch (status) {
        case DueStatus.disabled:
        case DueStatus.upcoming:
        case DueStatus.dueSoon:
        case DueStatus.snoozed:
          totalScore += 1.0;
        case DueStatus.dueToday:
          totalScore += 0.92;
        case DueStatus.overdue:
          final late = overdueDays(schedule, now: now);
          final ratio = late / (schedule.intervalDays < 1 ? 1 : schedule.intervalDays);
          // Smooth drop: 1 day overdue on a 7-day plant is ~0.77, deeply overdue hits 0.15 floor.
          final penalty = (0.15 + ratio * 0.65).clamp(0.15, 0.85);
          totalScore += (1.0 - penalty);
      }
    }
    return (totalScore / enabled.length).clamp(0.0, 1.0);
  }

  /// Summarizes a plant and all of its schedules as of [now].
  static PlantWithSummary summarizePlant(
    PlantRecord plant,
    List<CareScheduleRecord> schedules, {
    required DateTime now,
  }) {
    final plantSchedules = schedules
        .where((s) => s.plantId == plant.id && s.isEnabled)
        .toList();

    var overdueCount = 0;
    var dueTodayCount = 0;
    DueStatus primaryStatus = DueStatus.upcoming;
    DateTime? nextWaterDue;

    if (plantSchedules.isEmpty) {
      primaryStatus = DueStatus.disabled;
    } else {
      primaryStatus = DueStatus.disabled;
      for (final s in plantSchedules) {
        final status = computeDueStatus(s, now: now);
        if (status == DueStatus.overdue) overdueCount++;
        if (status == DueStatus.dueToday) dueTodayCount++;
        if (status.urgencyRank < primaryStatus.urgencyRank) {
          primaryStatus = status;
        }
        if (s.actionType == CareActionType.water) {
          nextWaterDue = effectiveDueDate(s);
        }
      }
    }

    return PlantWithSummary(
      plant: plant,
      schedules: schedules.where((s) => s.plantId == plant.id).toList(),
      primaryStatus: primaryStatus,
      nextWaterDue: nextWaterDue,
      healthScore: computeHealthScore(plantSchedules, now: now),
      overdueCount: overdueCount,
      dueTodayCount: dueTodayCount,
    );
  }

  /// Returns actionable tasks (overdue + due today) sorted by urgency, due
  /// date, action order, and plant name.
  static List<ScheduledTask> actionableTasks(
    List<PlantRecord> plants,
    List<CareScheduleRecord> schedules, {
    required DateTime now,
  }) {
    final plantById = {
      for (final p in plants)
        if (!p.isArchived) p.id: p,
    };
    final tasks = <ScheduledTask>[];
    for (final s in schedules) {
      final plant = plantById[s.plantId];
      if (plant == null || !s.isEnabled) continue;
      final task = evaluateTask(plant, s, now: now);
      if (task.status.isActionableNow) {
        tasks.add(task);
      }
    }
    tasks.sort((a, b) {
      final rankCmp = a.status.urgencyRank.compareTo(b.status.urgencyRank);
      if (rankCmp != 0) return rankCmp;
      final dueCmp = a.effectiveDueDate.compareTo(b.effectiveDueDate);
      if (dueCmp != 0) return dueCmp;
      final actionCmp =
          a.schedule.actionType.sortOrder.compareTo(b.schedule.actionType.sortOrder);
      if (actionCmp != 0) return actionCmp;
      return a.plant.name.toLowerCase().compareTo(b.plant.name.toLowerCase());
    });
    return tasks;
  }

  /// Groups tasks by care action type in display order, omitting empty groups.
  static Map<CareActionType, List<ScheduledTask>> groupTasksByAction(
    List<ScheduledTask> tasks,
  ) {
    final grouped = <CareActionType, List<ScheduledTask>>{};
    final sortedActions = CareActionType.values.toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    for (final action in sortedActions) {
      final matching = tasks.where((t) => t.schedule.actionType == action).toList();
      if (matching.isNotEmpty) {
        grouped[action] = matching;
      }
    }
    return grouped;
  }
}
