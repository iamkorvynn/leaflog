import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/backup_serializer.dart';
import 'package:leaflog/domain/logic/date_utils.dart';
import 'package:leaflog/domain/logic/measurement_trends.dart';
import 'package:leaflog/domain/logic/plant_query.dart';
import 'package:leaflog/domain/logic/schedule_calculator.dart';
import 'package:leaflog/domain/logic/stats_calculator.dart';
import 'package:leaflog/domain/models/app_preferences.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';
import 'package:leaflog/domain/models/units.dart';

Map<String, dynamic> _validBackupMap() {
  final backup = LeafLogBackup(
    schemaVersion: 1,
    exportedAt: DateTime.utc(2026, 12, 24, 9, 0),
    settings: const BackupSettings(
      themeMode: AppThemeChoice.light,
      unitSystem: UnitSystem.metric,
      notificationsEnabled: false,
      reminderHour: 9,
      reminderMinute: 0,
      onboardingCompleted: true,
    ),
    plants: [
      PlantRecord(
        id: 1,
        name: 'Fern',
        lightLevel: LightLevel.medium,
        waterIntervalDays: 7,
        createdAt: DateTime.utc(2026, 12, 1),
        updatedAt: DateTime.utc(2026, 12, 2),
      ),
    ],
    schedules: [
      CareScheduleRecord(
        id: 1,
        plantId: 1,
        actionType: CareActionType.water,
        intervalDays: 7,
        nextDueAt: DateTime.utc(2026, 12, 24),
      ),
    ],
    logs: [
      CareLogRecord(
        id: 1,
        plantId: 1,
        actionType: CareActionType.water,
        performedAt: DateTime.utc(2026, 12, 17),
      ),
    ],
    growthNotes: [
      GrowthNoteRecord(
        id: 1,
        plantId: 1,
        recordedAt: DateTime.utc(2026, 12, 10),
        heightCm: 20,
        leafCount: 8,
        note: 'Healthy',
      ),
    ],
  );
  return jsonDecode(BackupSerializer.encode(backup)) as Map<String, dynamic>;
}

void main() {
  group('Calendar & formatting edge cases', () {
    test('shortMonth maps January through December accurately', () {
      const expected = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      for (var m = 1; m <= 12; m++) {
        expect(LeafDateUtils.shortMonth(m), expected[m - 1]);
      }
      expect(LeafDateUtils.shortMonth(0), 'Jan');
      expect(LeafDateUtils.shortMonth(-4), 'Jan');
    });

    test('shortWeekday and initialWeekday map Monday through Sunday', () {
      const expected = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      const initials = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
      for (var i = 0; i < 7; i++) {
        final day = DateTime(2026, 12, 21 + i); // Dec 21 2026 is Monday
        expect(LeafDateUtils.shortWeekday(day), expected[i]);
        expect(LeafDateUtils.initialWeekday(day), initials[i]);
      }
    });

    test('daysBetween distinguishes leap year 2024 from non-leap 2026', () {
      expect(
        LeafDateUtils.daysBetween(DateTime(2024, 2, 28), DateTime(2024, 3, 1)),
        2,
      );
      expect(
        LeafDateUtils.daysBetween(DateTime(2026, 2, 28), DateTime(2026, 3, 1)),
        1,
      );
    });

    test('greetingForHour boundary 0 returns Quiet night', () {
      expect(LeafDateUtils.greetingForHour(0), 'Quiet night');
      expect(LeafDateUtils.greetingForHour(4), 'Quiet night');
      expect(LeafDateUtils.greetingForHour(23), 'Good night');
    });

    test('relativeDueLabel handles 2d, 6d, 10d, 21d, 29d, and 30d thresholds', () {
      final now = DateTime(2026, 12, 24);
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 22), now: now), '2 days overdue');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 26), now: now), 'In 2 days');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 30), now: now), 'In 6 days');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2027, 1, 3), now: now), 'In 1 week');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2027, 1, 14), now: now), 'In 3 weeks');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2027, 1, 22), now: now), 'In 4 weeks');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2027, 1, 23), now: now), '23 Jan 2027');
    });

    test('relativePastLabel handles 2d, 6d, and 7d boundary', () {
      final now = DateTime(2026, 12, 24);
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 22), now: now), '2 days ago');
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 18), now: now), '6 days ago');
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 17), now: now), '17 Dec');
    });

    test('UnitConverter decimals parameter controls precision', () {
      expect(UnitConverter.formatTemp(21.46, UnitSystem.metric, decimals: 0), '21°C');
      expect(UnitConverter.formatTemp(21.46, UnitSystem.metric, decimals: 2), '21.46°C');
      expect(UnitConverter.formatLength(12.345, UnitSystem.metric, decimals: 2), '12.35 cm');
      expect(UnitConverter.formatLengthDelta(-0.0, UnitSystem.metric), '0 cm');
      expect(UnitConverter.formatTemp(-5, UnitSystem.imperial), '23°F');
    });

    test('UnitSystem subtitles describe metric and imperial', () {
      expect(UnitSystem.metric.subtitle, 'Centimetres & °C');
      expect(UnitSystem.imperial.subtitle, 'Inches & °F');
      expect(UnitSystem.metric.label, 'Metric');
      expect(UnitSystem.imperial.label, 'Imperial');
    });
  });

  group('ScheduleCalculator edge cases', () {
    final now = DateTime(2026, 12, 24);

    PlantRecord plant(int id, String name) => PlantRecord(
          id: id,
          name: name,
          lightLevel: LightLevel.medium,
          waterIntervalDays: 7,
          createdAt: now,
          updatedAt: now,
        );

    test('snooze equal to nextDue does not alter effectiveDueDate', () {
      final s = CareScheduleRecord(
        id: 1,
        plantId: 1,
        actionType: CareActionType.water,
        intervalDays: 7,
        nextDueAt: now,
        snoozedUntil: now,
      );
      expect(ScheduleCalculator.effectiveDueDate(s), now);
    });

    test('computeHealthScore ignores disabled schedules', () {
      final schedules = [
        CareScheduleRecord(
          id: 1,
          plantId: 1,
          actionType: CareActionType.water,
          intervalDays: 7,
          nextDueAt: DateTime(2026, 12, 30),
          isEnabled: true,
        ),
        CareScheduleRecord(
          id: 2,
          plantId: 1,
          actionType: CareActionType.prune,
          intervalDays: 7,
          nextDueAt: DateTime(2026, 1, 1),
          isEnabled: false,
        ),
      ];
      expect(ScheduleCalculator.computeHealthScore(schedules, now: now), 1.0);
    });

    test('computeHealthScore averages healthy and overdue schedules', () {
      final schedules = [
        CareScheduleRecord(
          id: 1,
          plantId: 1,
          actionType: CareActionType.water,
          intervalDays: 7,
          nextDueAt: DateTime(2026, 12, 30), // 1.0
        ),
        CareScheduleRecord(
          id: 2,
          plantId: 1,
          actionType: CareActionType.mist,
          intervalDays: 7,
          nextDueAt: DateTime(2026, 11, 1), // floor 0.15
        ),
      ];
      expect(ScheduleCalculator.computeHealthScore(schedules, now: now), closeTo(0.575, 0.001));
    });

    test('actionableTasks tie-breaks by due date, action order, and name', () {
      final pA = plant(1, 'Aloe');
      final pB = plant(2, 'Bamboo');
      final tasks = ScheduleCalculator.actionableTasks(
        [pB, pA],
        [
          CareScheduleRecord(
            id: 1,
            plantId: 2,
            actionType: CareActionType.water,
            intervalDays: 7,
            nextDueAt: now,
          ),
          CareScheduleRecord(
            id: 2,
            plantId: 1,
            actionType: CareActionType.water,
            intervalDays: 7,
            nextDueAt: now,
          ),
          CareScheduleRecord(
            id: 3,
            plantId: 2,
            actionType: CareActionType.fertilize,
            intervalDays: 30,
            nextDueAt: now,
          ),
        ],
        now: now,
      );
      expect(tasks.map((t) => t.schedule.id).toList(), [2, 1, 3]);
    });

    test('evaluateTask populates overdueDays and daysUntilDue consistently', () {
      final t = ScheduleCalculator.evaluateTask(
        plant(1, 'Moss'),
        CareScheduleRecord(
          id: 1,
          plantId: 1,
          actionType: CareActionType.mist,
          intervalDays: 2,
          nextDueAt: DateTime(2026, 12, 21),
        ),
        now: now,
      );
      expect(t.status, DueStatus.overdue);
      expect(t.overdueDays, 3);
      expect(t.daysUntilDue, -3);
      expect(t.effectiveDueDate, DateTime(2026, 12, 21));
    });
  });

  group('Stats & MeasurementTrends edge cases', () {
    final now = DateTime(2026, 12, 24);

    test('calculateStreaks ignores future logs for longest streak', () {
      final logs = [
        CareLogRecord(id: 1, plantId: 1, actionType: CareActionType.water, performedAt: now),
        CareLogRecord(id: 2, plantId: 1, actionType: CareActionType.water, performedAt: DateTime(2026, 12, 25)),
        CareLogRecord(id: 3, plantId: 1, actionType: CareActionType.water, performedAt: DateTime(2026, 12, 26)),
      ];
      final s = StatsCalculator.calculateStreaks(logs, now: now);
      expect(s.currentStreakDays, 1);
      expect(s.longestStreakDays, 1);
    });

    test('calculateDailyBuckets returns zero counts for empty log history', () {
      final buckets = StatsCalculator.calculateDailyBuckets(const [], now: now);
      expect(buckets.length, 7);
      expect(buckets.every((b) => b.count == 0), isTrue);
    });

    test('StatsCalculator.summarize returns zeros for empty logs', () {
      final s = StatsCalculator.summarize(const [], now: now);
      expect(s.totalActions, 0);
      expect(s.skippedActions, 0);
      expect(s.actionsLast7Days, 0);
      expect(s.actionsLast30Days, 0);
      expect(s.streaks.currentStreakDays, 0);
    });

    test('MeasurementTrends handles note-only entries cleanly', () {
      final summary = MeasurementTrends.summarize([
        GrowthNoteRecord(id: 1, plantId: 1, recordedAt: now, note: 'Looks bright'),
        GrowthNoteRecord(id: 2, plantId: 1, recordedAt: now.add(const Duration(days: 5)), note: 'Repotted'),
      ]);
      expect(summary.totalEntries, 2);
      expect(summary.heightTrend.direction, TrendDirection.insufficient);
      expect(summary.leafTrend.direction, TrendDirection.insufficient);
    });

    test('MeasurementTrends returns null ratePerWeek when entries share a calendar day', () {
      final summary = MeasurementTrends.summarize([
        GrowthNoteRecord(id: 1, plantId: 1, recordedAt: DateTime(2026, 12, 24, 9), heightCm: 10),
        GrowthNoteRecord(id: 2, plantId: 1, recordedAt: DateTime(2026, 12, 24, 18), heightCm: 12),
      ]);
      expect(summary.heightTrend.delta, 2);
      expect(summary.heightTrend.ratePerWeek, isNull);
    });

    test('MeasurementTrends tracks min and max across dip and recovery', () {
      final summary = MeasurementTrends.summarize([
        GrowthNoteRecord(id: 1, plantId: 1, recordedAt: DateTime(2026, 12, 1), heightCm: 20),
        GrowthNoteRecord(id: 2, plantId: 1, recordedAt: DateTime(2026, 12, 8), heightCm: 15),
        GrowthNoteRecord(id: 3, plantId: 1, recordedAt: DateTime(2026, 12, 15), heightCm: 25),
      ]);
      expect(summary.heightTrend.min, 15);
      expect(summary.heightTrend.max, 25);
      expect(summary.heightTrend.direction, TrendDirection.growing);
    });
  });

  group('PlantQueryEngine edge cases', () {
    PlantWithSummary makeItem(int id, String name, {String? room, DateTime? watered, DateTime? due}) =>
        PlantWithSummary(
          plant: PlantRecord(
            id: id,
            name: name,
            room: room,
            lightLevel: LightLevel.medium,
            waterIntervalDays: 7,
            lastWateredAt: watered,
            createdAt: DateTime(2026, 12, 1),
            updatedAt: DateTime(2026, 12, 1),
          ),
          schedules: const [],
          primaryStatus: DueStatus.upcoming,
          nextWaterDue: due,
          healthScore: 1,
          overdueCount: 0,
          dueTodayCount: 0,
        );

    test('roomAsc tie-breaks by plant name', () {
      final items = [
        makeItem(1, 'Zinnia', room: 'Patio'),
        makeItem(2, 'Aster', room: 'Patio'),
      ];
      final res = PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.roomAsc));
      expect(res.map((e) => e.plant.name).toList(), ['Aster', 'Zinnia']);
    });

    test('recentlyWatered tie-breaks two unwatered plants by name', () {
      final items = [
        makeItem(1, 'Tulip'),
        makeItem(2, 'Daisy'),
      ];
      final res = PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.recentlyWatered));
      expect(res.map((e) => e.plant.name).toList(), ['Daisy', 'Tulip']);
    });

    test('dueSoonest places non-null water due before null', () {
      final items = [
        makeItem(1, 'Alpha', due: null),
        makeItem(2, 'Beta', due: DateTime(2026, 12, 28)),
      ];
      final res = PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.dueSoonest));
      expect(res.map((e) => e.plant.name).toList(), ['Beta', 'Alpha']);
    });

    test('countByRoom groups blank and null rooms under Unassigned', () {
      final plants = [
        makeItem(1, 'One', room: null).plant,
        makeItem(2, 'Two', room: '   ').plant,
        makeItem(3, 'Three', room: 'Hall').plant,
      ];
      expect(PlantQueryEngine.countByRoom(plants), {'Hall': 1, 'Unassigned': 2});
      expect(PlantQueryEngine.distinctRooms(plants), ['Hall']);
    });

    test('recentlyAdded tie-breaks identical timestamps by name', () {
      final items = [
        makeItem(1, 'Cedar'),
        makeItem(2, 'Birch'),
      ];
      final res = PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.recentlyAdded));
      expect(res.map((e) => e.plant.name).toList(), ['Birch', 'Cedar']);
    });
  });

  group('BackupSerializer exhaustive field validation', () {
    void expectInvalid(void Function(Map<String, dynamic> map) mutate, String reason) {
      test('rejects $reason', () {
        final map = _validBackupMap();
        mutate(map);
        final res = BackupSerializer.decodeAndValidate(jsonEncode(map));
        expect(res.isValid, isFalse, reason: 'Expected invalid for: $reason');
        expect(res.errors, isNotEmpty);
      });
    }

    expectInvalid((m) => m['exportedAt'] = null, 'null exportedAt');
    expectInvalid((m) => m['settings'] = null, 'missing settings');
    expectInvalid((m) => (m['settings'] as Map)['onboardingCompleted'] = 1, 'non-bool onboardingCompleted');
    expectInvalid((m) => (m['settings'] as Map)['reminderMinute'] = '0', 'string reminderMinute');
    expectInvalid((m) => (m['settings'] as Map)['defaultGreetingName'] = 42, 'int defaultGreetingName');
    expectInvalid((m) => m['plants'] = 'bad', 'non-array plants');
    expectInvalid((m) => (m['plants'] as List)[0] = 'bad', 'non-object plant');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['id'] = 0, 'zero plant id');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['isArchived'] = 'false', 'non-bool isArchived');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['fertilizeIntervalDays'] = '30', 'string fertilizeIntervalDays');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['pruneIntervalDays'] = -1, 'negative pruneIntervalDays');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['mistIntervalDays'] = 900, 'huge mistIntervalDays');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['targetTempC'] = 'warm', 'string targetTempC');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['targetHumidityPct'] = 50.5, 'double targetHumidityPct');
    expectInvalid((m) => ((m['plants'] as List)[0] as Map)['lastWateredAt'] = 'bad-date', 'invalid lastWateredAt');
    expectInvalid((m) => m['schedules'] = null, 'missing schedules array');
    expectInvalid((m) => (m['schedules'] as List)[0] = 123, 'non-object schedule');
    expectInvalid((m) => ((m['schedules'] as List)[0] as Map)['id'] = -2, 'negative schedule id');
    expectInvalid((m) => ((m['schedules'] as List)[0] as Map)['actionType'] = 'dance', 'invalid schedule actionType');
    expectInvalid((m) => ((m['schedules'] as List)[0] as Map)['intervalDays'] = 0, 'zero schedule intervalDays');
    expectInvalid((m) => ((m['schedules'] as List)[0] as Map)['isEnabled'] = 1, 'non-bool schedule isEnabled');
    expectInvalid((m) => ((m['schedules'] as List)[0] as Map)['snoozedUntil'] = 'nope', 'invalid snoozedUntil');
    expectInvalid((m) => m['logs'] = {}, 'non-array logs');
    expectInvalid((m) => (m['logs'] as List)[0] = null, 'null log entry');
    expectInvalid((m) => ((m['logs'] as List)[0] as Map)['id'] = 0, 'zero log id');
    expectInvalid((m) => ((m['logs'] as List)[0] as Map)['actionType'] = 'wave', 'invalid log actionType');
    expectInvalid((m) => ((m['logs'] as List)[0] as Map)['wasSkipped'] = 'no', 'non-bool wasSkipped');
    expectInvalid((m) => m['growthNotes'] = 'none', 'non-array growthNotes');
    expectInvalid((m) => (m['growthNotes'] as List)[0] = false, 'non-object growthNote');
    expectInvalid((m) => ((m['growthNotes'] as List)[0] as Map)['id'] = -1, 'negative growthNote id');
    expectInvalid((m) => ((m['growthNotes'] as List)[0] as Map)['heightCm'] = 'tall', 'string heightCm');
    expectInvalid((m) => ((m['growthNotes'] as List)[0] as Map)['leafCount'] = 3.5, 'double leafCount');
    expectInvalid((m) => ((m['growthNotes'] as List)[0] as Map)['recordedAt'] = 'yesterday', 'invalid recordedAt');
  });
}
