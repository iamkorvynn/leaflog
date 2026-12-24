import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/schedule_calculator.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';

PlantRecord _makePlant({
  int id = 1,
  String name = 'Plant A',
  bool archived = false,
}) =>
    PlantRecord(
      id: id,
      name: name,
      lightLevel: LightLevel.brightIndirect,
      waterIntervalDays: 7,
      isArchived: archived,
      createdAt: DateTime(2026, 12, 1),
      updatedAt: DateTime(2026, 12, 1),
    );

CareScheduleRecord _makeSchedule({
  int id = 1,
  int plantId = 1,
  CareActionType action = CareActionType.water,
  int interval = 7,
  required DateTime nextDue,
  DateTime? lastCompleted,
  DateTime? snoozedUntil,
  bool enabled = true,
}) =>
    CareScheduleRecord(
      id: id,
      plantId: plantId,
      actionType: action,
      intervalDays: interval,
      nextDueAt: nextDue,
      lastCompletedAt: lastCompleted,
      snoozedUntil: snoozedUntil,
      isEnabled: enabled,
    );

void main() {
  final today = DateTime(2026, 12, 24);

  group('ScheduleCalculator timing', () {
    test('computeNextDue adds interval days and clamps non-positive interval to 1', () {
      expect(
        ScheduleCalculator.computeNextDue(fromDate: today, intervalDays: 7),
        DateTime(2026, 12, 31),
      );
      expect(
        ScheduleCalculator.computeNextDue(fromDate: today, intervalDays: 0),
        DateTime(2026, 12, 25),
      );
      expect(
        ScheduleCalculator.computeNextDue(fromDate: today, intervalDays: -4),
        DateTime(2026, 12, 25),
      );
    });

    test('effectiveDueDate prefers later snoozedUntil date', () {
      final base = _makeSchedule(
        nextDue: DateTime(2026, 12, 22),
        snoozedUntil: DateTime(2026, 12, 26),
      );
      expect(ScheduleCalculator.effectiveDueDate(base), DateTime(2026, 12, 26));

      final earlierSnooze = _makeSchedule(
        nextDue: DateTime(2026, 12, 28),
        snoozedUntil: DateTime(2026, 12, 25),
      );
      expect(
        ScheduleCalculator.effectiveDueDate(earlierSnooze),
        DateTime(2026, 12, 28),
      );
    });

    test('computeDueStatus handles every status branch', () {
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(nextDue: DateTime(2026, 12, 20), enabled: false),
          now: today,
        ),
        DueStatus.disabled,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(nextDue: DateTime(2026, 12, 22)),
          now: today,
        ),
        DueStatus.overdue,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(nextDue: today),
          now: today,
        ),
        DueStatus.dueToday,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(nextDue: DateTime(2026, 12, 26)),
          now: today,
          dueSoonWindowDays: 2,
        ),
        DueStatus.dueSoon,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(nextDue: DateTime(2026, 12, 27)),
          now: today,
          dueSoonWindowDays: 2,
        ),
        DueStatus.upcoming,
      );
    });

    test('computeDueStatus evaluates snoozed future, today, and past', () {
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(
            nextDue: DateTime(2026, 12, 20),
            snoozedUntil: DateTime(2026, 12, 26),
          ),
          now: today,
        ),
        DueStatus.snoozed,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(
            nextDue: DateTime(2026, 12, 20),
            snoozedUntil: today,
          ),
          now: today,
        ),
        DueStatus.dueToday,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          _makeSchedule(
            nextDue: DateTime(2026, 12, 20),
            snoozedUntil: DateTime(2026, 12, 23),
          ),
          now: today,
        ),
        DueStatus.overdue,
      );
    });

    test('overdueDays and daysUntilDue calculate accurately', () {
      final overdue = _makeSchedule(nextDue: DateTime(2026, 12, 21));
      expect(ScheduleCalculator.overdueDays(overdue, now: today), 3);
      expect(ScheduleCalculator.daysUntilDue(overdue, now: today), -3);

      final future = _makeSchedule(nextDue: DateTime(2026, 12, 29));
      expect(ScheduleCalculator.overdueDays(future, now: today), 0);
      expect(ScheduleCalculator.daysUntilDue(future, now: today), 5);

      final disabled = _makeSchedule(nextDue: DateTime(2026, 12, 1), enabled: false);
      expect(ScheduleCalculator.overdueDays(disabled, now: today), 0);
    });
  });

  group('ScheduleCalculator advancement & snooze', () {
    test('advanceAfterCompletion updates lastCompletedAt and preserves undo snapshot', () {
      final prevLast = DateTime(2026, 12, 17);
      final prevDue = DateTime(2026, 12, 24);
      final schedule = _makeSchedule(
        interval: 5,
        nextDue: prevDue,
        lastCompleted: prevLast,
      );
      final performed = DateTime(2026, 12, 24, 15, 30);
      final result = ScheduleCalculator.advanceAfterCompletion(
        schedule,
        performedAt: performed,
      );

      expect(result.nextDueAt, DateTime(2026, 12, 29));
      expect(result.lastCompletedAt, performed);
      expect(result.previousDueAt, prevDue);
      expect(result.previousLastCompletedAt, prevLast);
    });

    test('advanceAfterSkip advances nextDue while keeping previous lastCompletedAt', () {
      final prevLast = DateTime(2026, 12, 10);
      final schedule = _makeSchedule(
        interval: 7,
        nextDue: DateTime(2026, 12, 17),
        lastCompleted: prevLast,
      );
      final result = ScheduleCalculator.advanceAfterSkip(
        schedule,
        skippedAt: today,
      );
      expect(result.nextDueAt, DateTime(2026, 12, 31));
      expect(result.lastCompletedAt, prevLast);
      expect(result.previousDueAt, DateTime(2026, 12, 17));
    });

    test('computeSnoozeUntil clamps days to minimum of 1', () {
      expect(
        ScheduleCalculator.computeSnoozeUntil(now: today, days: 0),
        DateTime(2026, 12, 25),
      );
      expect(
        ScheduleCalculator.computeSnoozeUntil(now: today, days: 3),
        DateTime(2026, 12, 27),
      );
    });

    test('recalculateForNewInterval uses lastCompletedAt when present', () {
      expect(
        ScheduleCalculator.recalculateForNewInterval(
          lastCompletedAt: DateTime(2026, 12, 20),
          fallbackFromDate: today,
          newIntervalDays: 10,
        ),
        DateTime(2026, 12, 30),
      );
      expect(
        ScheduleCalculator.recalculateForNewInterval(
          lastCompletedAt: null,
          fallbackFromDate: today,
          newIntervalDays: 10,
        ),
        DateTime(2027, 1, 3),
      );
    });
  });

  group('ScheduleCalculator health & summaries', () {
    test('computeHealthScore returns 1.0 when empty or all upcoming', () {
      expect(ScheduleCalculator.computeHealthScore(const [], now: today), 1.0);
      final upcoming = [_makeSchedule(nextDue: DateTime(2026, 12, 30))];
      expect(ScheduleCalculator.computeHealthScore(upcoming, now: today), 1.0);
    });

    test('computeHealthScore dips slightly for dueToday and further when overdue', () {
      final dueToday = [_makeSchedule(nextDue: today)];
      final late1 = [_makeSchedule(interval: 7, nextDue: DateTime(2026, 12, 23))];
      final late14 = [_makeSchedule(interval: 7, nextDue: DateTime(2026, 12, 10))];

      final sToday = ScheduleCalculator.computeHealthScore(dueToday, now: today);
      final sLate1 = ScheduleCalculator.computeHealthScore(late1, now: today);
      final sLate14 = ScheduleCalculator.computeHealthScore(late14, now: today);

      expect(sToday, closeTo(0.92, 0.001));
      expect(sLate1, lessThan(sToday));
      expect(sLate14, lessThan(sLate1));
      expect(sLate14, greaterThanOrEqualTo(0.15));
    });

    test('summarizePlant handles plants with no enabled schedules', () {
      final plant = _makePlant();
      final summary = ScheduleCalculator.summarizePlant(plant, const [], now: today);
      expect(summary.primaryStatus, DueStatus.disabled);
      expect(summary.healthScore, 1.0);
      expect(summary.nextWaterDue, isNull);
    });

    test('summarizePlant reports worst status and extracts water due date', () {
      final plant = _makePlant(id: 5);
      final schedules = [
        _makeSchedule(id: 1, plantId: 5, action: CareActionType.water, nextDue: DateTime(2026, 12, 28)),
        _makeSchedule(id: 2, plantId: 5, action: CareActionType.mist, nextDue: DateTime(2026, 12, 22)),
        _makeSchedule(id: 3, plantId: 5, action: CareActionType.fertilize, nextDue: today),
      ];
      final summary = ScheduleCalculator.summarizePlant(plant, schedules, now: today);
      expect(summary.primaryStatus, DueStatus.overdue);
      expect(summary.overdueCount, 1);
      expect(summary.dueTodayCount, 1);
      expect(summary.nextWaterDue, DateTime(2026, 12, 28));
    });

    test('actionableTasks excludes archived plants, disabled schedules, and upcoming items', () {
      final active = _makePlant(id: 1, name: 'Beta');
      final archived = _makePlant(id: 2, name: 'Alpha', archived: true);
      final second = _makePlant(id: 3, name: 'Cedar');
      final schedules = [
        _makeSchedule(id: 1, plantId: 1, action: CareActionType.fertilize, nextDue: today),
        _makeSchedule(id: 2, plantId: 2, action: CareActionType.water, nextDue: DateTime(2026, 12, 20)),
        _makeSchedule(id: 3, plantId: 3, action: CareActionType.water, nextDue: DateTime(2026, 12, 22)),
        _makeSchedule(id: 4, plantId: 3, action: CareActionType.mist, nextDue: DateTime(2026, 12, 30)),
        _makeSchedule(id: 5, plantId: 1, action: CareActionType.prune, nextDue: today, enabled: false),
      ];

      final tasks = ScheduleCalculator.actionableTasks(
        [active, archived, second],
        schedules,
        now: today,
      );
      expect(tasks.length, 2);
      expect(tasks.first.plant.name, 'Cedar');
      expect(tasks.last.plant.name, 'Beta');
    });

    test('groupTasksByAction orders groups and omits empty actions', () {
      final p1 = _makePlant(id: 1, name: 'Fern');
      final tasks = ScheduleCalculator.actionableTasks(
        [p1],
        [
          _makeSchedule(id: 1, plantId: 1, action: CareActionType.fertilize, nextDue: today),
          _makeSchedule(id: 2, plantId: 1, action: CareActionType.water, nextDue: today),
        ],
        now: today,
      );
      final grouped = ScheduleCalculator.groupTasksByAction(tasks);
      expect(grouped.keys.toList(), [CareActionType.water, CareActionType.fertilize]);
      expect(grouped[CareActionType.water]?.length, 1);
      expect(grouped[CareActionType.mist], isNull);
    });
  });
}
