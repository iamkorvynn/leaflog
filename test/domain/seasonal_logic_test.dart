import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/seasonal_logic.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';
import 'package:leaflog/domain/models/seasonal_records.dart';

PlantRecord _plant({
  required int id,
  required String name,
  bool isArchived = false,
}) {
  final ts = DateTime(2026, 1, 1);
  return PlantRecord(
    id: id,
    name: name,
    lightLevel: LightLevel.brightIndirect,
    waterIntervalDays: 7,
    isArchived: isArchived,
    createdAt: ts,
    updatedAt: ts,
  );
}

CareScheduleRecord _schedule({
  required int id,
  required int plantId,
  required CareActionType action,
  required DateTime nextDueAt,
  int intervalDays = 7,
  DateTime? snoozedUntil,
  bool isEnabled = true,
}) {
  return CareScheduleRecord(
    id: id,
    plantId: plantId,
    actionType: action,
    intervalDays: intervalDays,
    nextDueAt: nextDueAt,
    snoozedUntil: snoozedUntil,
    isEnabled: isEnabled,
  );
}

void main() {
  test('Season and Hemisphere parse storage keys cleanly and fail safely on unknown values', () {
    for (final season in Season.values) {
      expect(Season.tryParse(season.storageKey), season);
      expect(Season.tryParse('  ${season.storageKey.toUpperCase()}  '), season);
      expect(season.careFocus, isNotEmpty);
      expect(season.description, isNotEmpty);
    }
    expect(Season.tryParse('monsoon'), isNull);
    expect(Season.tryParse(null), isNull);
    expect(() => Season.fromStorageKey('unknown'), throwsFormatException);

    expect(Hemisphere.tryParse('northern'), Hemisphere.northern);
    expect(Hemisphere.tryParse(' SOUTHERN '), Hemisphere.southern);
    expect(Hemisphere.tryParse('equator'), isNull);
    expect(Hemisphere.tryParse(null), isNull);
    expect(() => Hemisphere.fromStorageKey('west'), throwsFormatException);
  });

  test('seasonForDate maps all 12 months oppositely across hemispheres', () {
    const northernExpected = <int, Season>{
      1: Season.winter,
      2: Season.winter,
      3: Season.spring,
      4: Season.spring,
      5: Season.spring,
      6: Season.summer,
      7: Season.summer,
      8: Season.summer,
      9: Season.autumn,
      10: Season.autumn,
      11: Season.autumn,
      12: Season.winter,
    };
    const opposite = <Season, Season>{
      Season.spring: Season.autumn,
      Season.summer: Season.winter,
      Season.autumn: Season.spring,
      Season.winter: Season.summer,
    };

    for (var month = 1; month <= 12; month++) {
      final date = DateTime(2026, month, 15);
      final north = SeasonalLogic.seasonForDate(date, Hemisphere.northern);
      final south = SeasonalLogic.seasonForDate(date, Hemisphere.southern);
      expect(north, northernExpected[month]);
      expect(south, opposite[north]);
    }
  });

  test(
    'seasonMonths returns ordered month triplets matching seasonMonthsLabel',
    () {
      expect(SeasonalLogic.seasonMonths(Season.winter, Hemisphere.northern), [
        12,
        1,
        2,
      ]);
      expect(SeasonalLogic.seasonMonths(Season.winter, Hemisphere.southern), [
        6,
        7,
        8,
      ]);
      expect(
        SeasonalLogic.seasonMonthsLabel(Season.winter, Hemisphere.northern),
        'Dec – Feb',
      );
      expect(
        SeasonalLogic.seasonMonthsLabel(Season.spring, Hemisphere.southern),
        'Sep – Nov',
      );
    },
  );

  test('intervalMultiplier reflects documented seasonal pacing rules', () {
    expect(
      SeasonalLogic.intervalMultiplier(Season.winter, CareActionType.water),
      1.4,
    );
    expect(
      SeasonalLogic.intervalMultiplier(Season.summer, CareActionType.water),
      0.85,
    );
    expect(
      SeasonalLogic.intervalMultiplier(Season.winter, CareActionType.fertilize),
      2.0,
    );
    expect(
      SeasonalLogic.intervalMultiplier(Season.spring, CareActionType.fertilize),
      0.9,
    );
    expect(
      SeasonalLogic.intervalMultiplier(Season.summer, CareActionType.mist),
      0.85,
    );
    expect(
      SeasonalLogic.intervalMultiplier(Season.winter, CareActionType.prune),
      1.5,
    );
    expect(
      SeasonalLogic.intervalMultiplier(Season.winter, CareActionType.repot),
      1.5,
    );
  });

  test(
    'adjustedIntervalDays rounds accurately and clamps to at least 1 day',
    () {
      expect(
        SeasonalLogic.adjustedIntervalDays(
          10,
          Season.winter,
          CareActionType.water,
        ),
        14,
      );
      expect(
        SeasonalLogic.adjustedIntervalDays(
          7,
          Season.summer,
          CareActionType.water,
        ),
        6,
      );
      expect(
        SeasonalLogic.adjustedIntervalDays(
          30,
          Season.winter,
          CareActionType.fertilize,
        ),
        60,
      );
      expect(
        SeasonalLogic.adjustedIntervalDays(
          1,
          Season.summer,
          CareActionType.water,
        ),
        1,
      );
      expect(
        SeasonalLogic.adjustedIntervalDays(
          0,
          Season.winter,
          CareActionType.water,
        ),
        1,
      );
    },
  );

  test(
    'seasonStart and nextSeasonStart handle year rollover and boundary dates',
    () {
      expect(
        SeasonalLogic.seasonStart(DateTime(2026, 12, 26), Hemisphere.northern),
        DateTime(2026, 12, 1),
      );
      expect(
        SeasonalLogic.nextSeasonStart(
          DateTime(2026, 12, 26),
          Hemisphere.northern,
        ),
        DateTime(2027, 3, 1),
      );
      expect(
        SeasonalLogic.seasonStart(DateTime(2027, 1, 15), Hemisphere.northern),
        DateTime(2026, 12, 1),
      );
      expect(
        SeasonalLogic.nextSeasonStart(
          DateTime(2027, 2, 28),
          Hemisphere.northern,
        ),
        DateTime(2027, 3, 1),
      );
      expect(
        SeasonalLogic.nextSeasonStart(
          DateTime(2027, 3, 1),
          Hemisphere.northern,
        ),
        DateTime(2027, 6, 1),
      );
      expect(
        SeasonalLogic.nextSeasonStart(
          DateTime(2026, 11, 30),
          Hemisphere.southern,
        ),
        DateTime(2026, 12, 1),
      );
      expect(
        SeasonalLogic.daysUntilNextSeason(
          DateTime(2026, 11, 30),
          Hemisphere.southern,
        ),
        1,
      );
    },
  );

  test('seasonProgress stays within 0..1 and accounts for leap years', () {
    expect(
      SeasonalLogic.seasonProgress(DateTime(2026, 12, 1), Hemisphere.northern),
      0.0,
    );
    // 2026-12-01 to 2027-03-01 is 90 days; 2027-02-28 is day 89.
    expect(
      SeasonalLogic.seasonProgress(DateTime(2027, 2, 28), Hemisphere.northern),
      closeTo(89 / 90, 0.0001),
    );
    // Leap year winter 2023-12-01 to 2024-03-01 is 91 days; 2024-02-29 is day 90.
    expect(
      SeasonalLogic.seasonProgress(DateTime(2024, 2, 29), Hemisphere.northern),
      closeTo(90 / 91, 0.0001),
    );
    expect(
      SeasonalLogic.seasonProgress(DateTime(2026, 7, 16), Hemisphere.southern),
      closeTo(45 / 92, 0.0001),
    );
  });

  test('upcomingSeasonalTasks filters archived, disabled, overdue, and out-of-window tasks', () {
    final now = DateTime(2026, 12, 26, 14, 30);
    final plants = [
      _plant(id: 1, name: 'Monstera'),
      _plant(id: 2, name: 'Aloe'),
      _plant(id: 3, name: 'Old Fern', isArchived: true),
    ];
    final schedules = [
      // Due today
      _schedule(
        id: 1,
        plantId: 2,
        action: CareActionType.water,
        nextDueAt: DateTime(2026, 12, 26),
      ),
      // Due same day, later action order
      _schedule(
        id: 2,
        plantId: 1,
        action: CareActionType.fertilize,
        nextDueAt: DateTime(2026, 12, 26),
      ),
      // Due same day, earlier plant name
      _schedule(
        id: 3,
        plantId: 1,
        action: CareActionType.water,
        nextDueAt: DateTime(2026, 12, 26),
      ),
      // Snoozed into January
      _schedule(
        id: 4,
        plantId: 1,
        action: CareActionType.mist,
        nextDueAt: DateTime(2026, 12, 27),
        snoozedUntil: DateTime(2027, 1, 5),
      ),
      // Exactly at +60 day boundary
      _schedule(
        id: 5,
        plantId: 2,
        action: CareActionType.prune,
        nextDueAt: DateTime(2027, 2, 24),
      ),
      // Excluded: +61 days
      _schedule(
        id: 6,
        plantId: 2,
        action: CareActionType.repot,
        nextDueAt: DateTime(2027, 2, 25),
      ),
      // Excluded: overdue
      _schedule(
        id: 7,
        plantId: 1,
        action: CareActionType.prune,
        nextDueAt: DateTime(2026, 12, 25),
      ),
      // Excluded: disabled
      _schedule(
        id: 8,
        plantId: 1,
        action: CareActionType.repot,
        nextDueAt: DateTime(2027, 1, 10),
        isEnabled: false,
      ),
      // Excluded: archived plant
      _schedule(
        id: 9,
        plantId: 3,
        action: CareActionType.water,
        nextDueAt: DateTime(2026, 12, 28),
      ),
    ];

    final tasks = SeasonalLogic.upcomingSeasonalTasks(
      plants,
      schedules,
      now: now,
      hemisphere: Hemisphere.southern,
      daysAhead: 60,
    );

    expect(tasks.length, 5);
    expect(
      tasks
          .map(
            (t) =>
                '${t.plantName}:${t.action.storageKey}:${t.dueDate.month}/${t.dueDate.day}',
          )
          .toList(),
      [
        'Aloe:water:12/26',
        'Monstera:water:12/26',
        'Monstera:fertilize:12/26',
        'Monstera:mist:1/5',
        'Aloe:prune:2/24',
      ],
    );
    expect(tasks.every((t) => t.season == Season.summer), isTrue);

    expect(
      SeasonalLogic.upcomingSeasonalTasks(
        plants,
        schedules,
        now: now,
        daysAhead: -1,
      ),
      isEmpty,
    );
  });

  test('tasksByMonth groups chronologically across year boundaries', () {
    final tasks = [
      SeasonalTask(
        plantId: 1,
        plantName: 'Pothos',
        action: CareActionType.prune,
        dueDate: DateTime(2027, 2, 10),
        season: Season.winter,
      ),
      SeasonalTask(
        plantId: 1,
        plantName: 'Pothos',
        action: CareActionType.water,
        dueDate: DateTime(2026, 12, 29),
        season: Season.winter,
      ),
      SeasonalTask(
        plantId: 2,
        plantName: 'Snake plant',
        action: CareActionType.fertilize,
        dueDate: DateTime(2027, 1, 8),
        season: Season.winter,
      ),
      SeasonalTask(
        plantId: 1,
        plantName: 'Pothos',
        action: CareActionType.mist,
        dueDate: DateTime(2027, 1, 2),
        season: Season.winter,
      ),
    ];

    final grouped = SeasonalLogic.tasksByMonth(tasks);
    expect(grouped.keys.toList(), [
      DateTime(2026, 12),
      DateTime(2027, 1),
      DateTime(2027, 2),
    ]);
    expect(grouped[DateTime(2027, 1)]!.map((t) => t.dueDate.day).toList(), [
      2,
      8,
    ]);
    expect(SeasonalLogic.monthYearLabel(DateTime(2026, 12)), 'December 2026');
    expect(SeasonalLogic.monthYearLabel(DateTime(2027, 1)), 'January 2027');
  });
}
