import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/backup_serializer.dart';
import 'package:leaflog/domain/logic/date_utils.dart';
import 'package:leaflog/domain/logic/plant_query.dart';
import 'package:leaflog/domain/logic/schedule_calculator.dart';
import 'package:leaflog/domain/logic/stats_calculator.dart';
import 'package:leaflog/domain/logic/validators.dart';
import 'package:leaflog/domain/models/app_preferences.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';
import 'package:leaflog/domain/models/units.dart';

void main() {
  final today = DateTime(2026, 12, 24);

  group('CareActionType individual contracts', () {
    test('water metadata', () {
      expect(CareActionType.water.label, 'Water');
      expect(CareActionType.water.pastTense, 'Watered');
      expect(CareActionType.water.defaultIntervalDays, 7);
    });
    test('fertilize metadata', () {
      expect(CareActionType.fertilize.label, 'Fertilize');
      expect(CareActionType.fertilize.pastTense, 'Fertilized');
      expect(CareActionType.fertilize.defaultIntervalDays, 30);
    });
    test('mist metadata', () {
      expect(CareActionType.mist.label, 'Mist');
      expect(CareActionType.mist.pastTense, 'Misted');
      expect(CareActionType.mist.defaultIntervalDays, 3);
    });
    test('prune metadata', () {
      expect(CareActionType.prune.label, 'Prune');
      expect(CareActionType.prune.pastTense, 'Pruned');
      expect(CareActionType.prune.defaultIntervalDays, 90);
    });
    test('repot metadata', () {
      expect(CareActionType.repot.label, 'Repot');
      expect(CareActionType.repot.pastTense, 'Repotted');
      expect(CareActionType.repot.defaultIntervalDays, 365);
    });
  });

  group('LightLevel individual contracts', () {
    test('low light labels', () {
      expect(LightLevel.low.label, 'Low');
      expect(LightLevel.low.shortLabel, 'Low');
    });
    test('medium light labels', () {
      expect(LightLevel.medium.label, 'Medium');
      expect(LightLevel.medium.shortLabel, 'Medium');
    });
    test('brightIndirect light labels', () {
      expect(LightLevel.brightIndirect.label, 'Bright indirect');
      expect(LightLevel.brightIndirect.shortLabel, 'Bright');
    });
    test('direct light labels', () {
      expect(LightLevel.direct.label, 'Direct sun');
      expect(LightLevel.direct.shortLabel, 'Direct');
    });
  });

  group('PlantRecord displayRoom', () {
    PlantRecord p(String? room) => PlantRecord(
          id: 1,
          name: 'Herb',
          room: room,
          lightLevel: LightLevel.medium,
          waterIntervalDays: 5,
          createdAt: today,
          updatedAt: today,
        );

    test('null room displays Unassigned', () => expect(p(null).displayRoom, 'Unassigned'));
    test('empty room displays Unassigned', () => expect(p('').displayRoom, 'Unassigned'));
    test('whitespace room displays Unassigned', () => expect(p('   ').displayRoom, 'Unassigned'));
    test('trimmed room displays cleanly', () => expect(p('  Balcony  ').displayRoom, 'Balcony'));
  });

  group('ScheduleCalculator dueSoonWindow variations', () {
    CareScheduleRecord sched(DateTime due) => CareScheduleRecord(
          id: 1,
          plantId: 1,
          actionType: CareActionType.water,
          intervalDays: 7,
          nextDueAt: due,
        );

    test('window 0 marks tomorrow as upcoming', () {
      expect(
        ScheduleCalculator.computeDueStatus(
          sched(DateTime(2026, 12, 25)),
          now: today,
          dueSoonWindowDays: 0,
        ),
        DueStatus.upcoming,
      );
    });
    test('window 1 marks tomorrow as dueSoon and +2 as upcoming', () {
      expect(
        ScheduleCalculator.computeDueStatus(
          sched(DateTime(2026, 12, 25)),
          now: today,
          dueSoonWindowDays: 1,
        ),
        DueStatus.dueSoon,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          sched(DateTime(2026, 12, 26)),
          now: today,
          dueSoonWindowDays: 1,
        ),
        DueStatus.upcoming,
      );
    });
    test('window 5 marks +5 as dueSoon and +6 as upcoming', () {
      expect(
        ScheduleCalculator.computeDueStatus(
          sched(DateTime(2026, 12, 29)),
          now: today,
          dueSoonWindowDays: 5,
        ),
        DueStatus.dueSoon,
      );
      expect(
        ScheduleCalculator.computeDueStatus(
          sched(DateTime(2026, 12, 30)),
          now: today,
          dueSoonWindowDays: 5,
        ),
        DueStatus.upcoming,
      );
    });
  });

  group('StatsCalculator streak continuity', () {
    CareLogRecord logAt(int id, int daysAgo, {bool skipped = false}) => CareLogRecord(
          id: id,
          plantId: 1,
          actionType: CareActionType.water,
          performedAt: LeafDateUtils.addDays(today, -daysAgo),
          wasSkipped: skipped,
        );

    test('14 consecutive days produces 14-day current and longest streak', () {
      final logs = [for (var i = 0; i < 14; i++) logAt(i + 1, i)];
      final res = StatsCalculator.calculateStreaks(logs, now: today);
      expect(res.currentStreakDays, 14);
      expect(res.longestStreakDays, 14);
      expect(res.activeDaysTotal, 14);
    });

    test('skipped entry in the middle breaks streak continuity', () {
      final logs = [
        logAt(1, 0),
        logAt(2, 1, skipped: true),
        logAt(3, 2),
        logAt(4, 3),
      ];
      final res = StatsCalculator.calculateStreaks(logs, now: today);
      expect(res.currentStreakDays, 1);
      expect(res.longestStreakDays, 2);
      expect(res.activeDaysTotal, 3);
    });

    test('out-of-order logs still compute accurate streaks', () {
      final logs = [logAt(1, 3), logAt(2, 0), logAt(3, 2), logAt(4, 1)];
      final res = StatsCalculator.calculateStreaks(logs, now: today);
      expect(res.currentStreakDays, 4);
      expect(res.longestStreakDays, 4);
    });

    test('30-day window excludes day 30 ago (31st day)', () {
      final logs = [logAt(1, 29), logAt(2, 30)];
      final summary = StatsCalculator.summarize(logs, now: today);
      expect(summary.actionsLast30Days, 1);
      expect(summary.totalActions, 2);
    });

    test('7-day window includes day 6 ago and excludes day 7 ago', () {
      final logs = [logAt(1, 6), logAt(2, 7)];
      final summary = StatsCalculator.summarize(logs, now: today);
      expect(summary.actionsLast7Days, 1);
    });
  });

  group('UnitConverter & Validators additional boundaries', () {
    test('0 cm converts to 0 in and 0 in converts to 0 cm', () {
      expect(UnitConverter.cmToInches(0), 0);
      expect(UnitConverter.inchesToCm(0), 0);
    });
    test('body temperature 37C converts to 98.6F', () {
      expect(UnitConverter.cToF(37), closeTo(98.6, 0.01));
      expect(UnitConverter.fToC(98.6), closeTo(37, 0.01));
    });
    test('validateGrowthEntry accepts height-only and leafCount-only', () {
      expect(LeafValidators.validateGrowthEntry(heightCm: 0.1), isNull);
      expect(LeafValidators.validateGrowthEntry(heightCm: 2000), isNull);
      expect(LeafValidators.validateGrowthEntry(leafCount: 10000), isNull);
    });
    test('validateGrowthEntry rejects negative infinity height', () {
      expect(LeafValidators.validateGrowthEntry(heightCm: double.negativeInfinity), isNotNull);
    });
    test('validateTargetTempC rejects negative infinity', () {
      expect(LeafValidators.validateTargetTempC(double.negativeInfinity), isNotNull);
    });
    test('validatePlantName trims whitespace before checking emptiness', () {
      expect(LeafValidators.validatePlantName('\t\n  '), isNotNull);
      expect(LeafValidators.validatePlantName('  Basil  '), isNull);
    });
    test('PlantFilter copyWith preserves existing fields when omitted', () {
      const f = PlantFilter(
        searchQuery: 'mint',
        room: 'Kitchen',
        lightLevel: LightLevel.direct,
        dueStatus: DueStatus.dueToday,
        includeArchived: true,
        sort: PlantSort.nameDesc,
      );
      final copied = f.copyWith();
      expect(copied.searchQuery, 'mint');
      expect(copied.room, 'Kitchen');
      expect(copied.lightLevel, LightLevel.direct);
      expect(copied.dueStatus, DueStatus.dueToday);
      expect(copied.includeArchived, isTrue);
      expect(copied.sort, PlantSort.nameDesc);
    });
    test('BackupSerializer accepts schemaVersion 1 with null app tag', () {
      final json = '''
      {
        "schemaVersion": 1,
        "exportedAt": "2026-12-24T00:00:00Z",
        "settings": {
          "themeMode": "light",
          "unitSystem": "metric",
          "notificationsEnabled": false,
          "reminderHour": 9,
          "reminderMinute": 0,
          "onboardingCompleted": true
        },
        "plants": [],
        "schedules": [],
        "logs": [],
        "growthNotes": []
      }
      ''';
      final res = BackupSerializer.decodeAndValidate(json);
      expect(res.isValid, isTrue);
      expect(res.backup!.settings.themeMode, AppThemeChoice.light);
    });
  });
}
