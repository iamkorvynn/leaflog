import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/date_utils.dart';
import 'package:leaflog/domain/logic/validators.dart';

void main() {
  group('LeafDateUtils', () {
    test('startOfDay strips hours, minutes, seconds', () {
      final dt = DateTime(2026, 5, 14, 23, 59, 59, 999);
      final start = LeafDateUtils.startOfDay(dt);
      expect(start, DateTime(2026, 5, 14));
    });

    test('addDays crosses month and year boundaries cleanly', () {
      expect(LeafDateUtils.addDays(DateTime(2026, 1, 30), 3), DateTime(2026, 2, 2));
      expect(LeafDateUtils.addDays(DateTime(2026, 12, 31), 1), DateTime(2027, 1, 1));
      expect(LeafDateUtils.addDays(DateTime(2024, 2, 28), 1), DateTime(2024, 2, 29));
      expect(LeafDateUtils.addDays(DateTime(2026, 3, 1), -1), DateTime(2026, 2, 28));
    });

    test('daysBetween computes signed calendar day difference', () {
      expect(
        LeafDateUtils.daysBetween(
          DateTime(2026, 12, 20, 23, 55),
          DateTime(2026, 12, 21, 0, 5),
        ),
        1,
      );
      expect(
        LeafDateUtils.daysBetween(
          DateTime(2026, 12, 24),
          DateTime(2026, 12, 20),
        ),
        -4,
      );
      expect(
        LeafDateUtils.daysBetween(
          DateTime(2026, 12, 24, 8),
          DateTime(2026, 12, 24, 22),
        ),
        0,
      );
    });

    test('isSameDay ignores time component', () {
      expect(
        LeafDateUtils.isSameDay(
          DateTime(2026, 6, 1, 0, 0),
          DateTime(2026, 6, 1, 23, 59),
        ),
        isTrue,
      );
      expect(
        LeafDateUtils.isSameDay(DateTime(2026, 6, 1), DateTime(2026, 6, 2)),
        isFalse,
      );
    });

    test('isoWeekStart returns Monday for Monday, Wednesday, and Sunday', () {
      expect(LeafDateUtils.isoWeekStart(DateTime(2026, 12, 21)), DateTime(2026, 12, 21));
      expect(LeafDateUtils.isoWeekStart(DateTime(2026, 12, 23)), DateTime(2026, 12, 21));
      expect(LeafDateUtils.isoWeekStart(DateTime(2026, 12, 27)), DateTime(2026, 12, 21));
    });

    test('greetingForHour covers all time bands and clamps out-of-range', () {
      expect(LeafDateUtils.greetingForHour(-3), 'Quiet night');
      expect(LeafDateUtils.greetingForHour(2), 'Quiet night');
      expect(LeafDateUtils.greetingForHour(5), 'Good morning');
      expect(LeafDateUtils.greetingForHour(11), 'Good morning');
      expect(LeafDateUtils.greetingForHour(12), 'Good afternoon');
      expect(LeafDateUtils.greetingForHour(16), 'Good afternoon');
      expect(LeafDateUtils.greetingForHour(17), 'Good evening');
      expect(LeafDateUtils.greetingForHour(20), 'Good evening');
      expect(LeafDateUtils.greetingForHour(21), 'Good night');
      expect(LeafDateUtils.greetingForHour(40), 'Good night');
    });

    test('weekday and month labels format accurately', () {
      expect(LeafDateUtils.shortWeekday(DateTime(2026, 12, 21)), 'Mon');
      expect(LeafDateUtils.shortWeekday(DateTime(2026, 12, 27)), 'Sun');
      expect(LeafDateUtils.initialWeekday(DateTime(2026, 12, 22)), 'T');
      expect(LeafDateUtils.shortMonth(1), 'Jan');
      expect(LeafDateUtils.shortMonth(12), 'Dec');
      expect(LeafDateUtils.shortMonth(99), 'Dec');
    });

    test('formatShortDate hides current year and shows other years', () {
      final now = DateTime(2026, 12, 24);
      expect(LeafDateUtils.formatShortDate(DateTime(2026, 5, 4), now: now), '4 May');
      expect(LeafDateUtils.formatShortDate(DateTime(2025, 5, 4), now: now), '4 May 2025');
    });

    test('relativeDueLabel handles overdue, today, tomorrow, days, weeks, and dates', () {
      final now = DateTime(2026, 12, 24);
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 19), now: now), '5 days overdue');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 23), now: now), '1 day overdue');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 24), now: now), 'Today');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 25), now: now), 'Tomorrow');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 28), now: now), 'In 4 days');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2026, 12, 31), now: now), 'In 1 week');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2027, 1, 7), now: now), 'In 2 weeks');
      expect(LeafDateUtils.relativeDueLabel(DateTime(2027, 3, 1), now: now), '1 Mar 2027');
    });

    test('relativePastLabel handles today, yesterday, days ago, and older dates', () {
      final now = DateTime(2026, 12, 24);
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 24), now: now), 'Today');
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 23), now: now), 'Yesterday');
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 20), now: now), '4 days ago');
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 1), now: now), '1 Dec');
      expect(LeafDateUtils.relativePastLabel(DateTime(2026, 12, 29), now: now), '29 Dec');
    });

    test('formatTime24 pads single digits and clamps invalid inputs', () {
      expect(LeafDateUtils.formatTime24(9, 5), '09:05');
      expect(LeafDateUtils.formatTime24(23, 59), '23:59');
      expect(LeafDateUtils.formatTime24(-1, 90), '00:59');
    });
  });

  group('LeafValidators', () {
    test('validatePlantName rejects null, empty, whitespace, and oversized names', () {
      expect(LeafValidators.validatePlantName(null), isNotNull);
      expect(LeafValidators.validatePlantName(''), isNotNull);
      expect(LeafValidators.validatePlantName('   '), isNotNull);
      expect(
        LeafValidators.validatePlantName('a' * (LeafValidators.maxNameLength + 1)),
        isNotNull,
      );
      expect(LeafValidators.validatePlantName('Fern'), isNull);
      expect(
        LeafValidators.validatePlantName('a' * LeafValidators.maxNameLength),
        isNull,
      );
    });

    test('validateSpecies, validateRoom, and validateNotes enforce max length', () {
      expect(LeafValidators.validateSpecies(null), isNull);
      expect(LeafValidators.validateSpecies('a' * 101), isNotNull);
      expect(LeafValidators.validateRoom('Kitchen'), isNull);
      expect(LeafValidators.validateRoom('a' * 61), isNotNull);
      expect(LeafValidators.validateNotes('Water sparingly'), isNull);
      expect(LeafValidators.validateNotes('a' * 1001), isNotNull);
    });

    test('validateIntervalDays checks required and bounds', () {
      expect(LeafValidators.validateIntervalDays(null, required: false), isNull);
      expect(LeafValidators.validateIntervalDays(null, required: true), isNotNull);
      expect(LeafValidators.validateIntervalDays(0), isNotNull);
      expect(LeafValidators.validateIntervalDays(-5), isNotNull);
      expect(LeafValidators.validateIntervalDays(1), isNull);
      expect(LeafValidators.validateIntervalDays(730), isNull);
      expect(LeafValidators.validateIntervalDays(731), isNotNull);
    });

    test('validateTargetTempC enforces finite bounds', () {
      expect(LeafValidators.validateTargetTempC(null), isNull);
      expect(LeafValidators.validateTargetTempC(double.nan), isNotNull);
      expect(LeafValidators.validateTargetTempC(double.infinity), isNotNull);
      expect(LeafValidators.validateTargetTempC(-10.1), isNotNull);
      expect(LeafValidators.validateTargetTempC(-10), isNull);
      expect(LeafValidators.validateTargetTempC(22.5), isNull);
      expect(LeafValidators.validateTargetTempC(55), isNull);
      expect(LeafValidators.validateTargetTempC(55.1), isNotNull);
    });

    test('validateTargetHumidity enforces 0..100', () {
      expect(LeafValidators.validateTargetHumidity(null), isNull);
      expect(LeafValidators.validateTargetHumidity(-1), isNotNull);
      expect(LeafValidators.validateTargetHumidity(0), isNull);
      expect(LeafValidators.validateTargetHumidity(60), isNull);
      expect(LeafValidators.validateTargetHumidity(100), isNull);
      expect(LeafValidators.validateTargetHumidity(101), isNotNull);
    });

    test('validateGrowthEntry requires at least one field and checks bounds', () {
      expect(LeafValidators.validateGrowthEntry(), isNotNull);
      expect(LeafValidators.validateGrowthEntry(note: '   '), isNotNull);
      expect(LeafValidators.validateGrowthEntry(note: 'New shoot'), isNull);
      expect(LeafValidators.validateGrowthEntry(heightCm: 15.2), isNull);
      expect(LeafValidators.validateGrowthEntry(heightCm: 0), isNotNull);
      expect(LeafValidators.validateGrowthEntry(heightCm: 2500), isNotNull);
      expect(LeafValidators.validateGrowthEntry(heightCm: double.nan), isNotNull);
      expect(LeafValidators.validateGrowthEntry(leafCount: 0), isNull);
      expect(LeafValidators.validateGrowthEntry(leafCount: 12), isNull);
      expect(LeafValidators.validateGrowthEntry(leafCount: -1), isNotNull);
      expect(LeafValidators.validateGrowthEntry(leafCount: 10001), isNotNull);
      expect(LeafValidators.validateGrowthEntry(note: 'a' * 1001), isNotNull);
    });

    test('validateReminderTime checks 0..23 and 0..59', () {
      expect(LeafValidators.validateReminderTime(0, 0), isNull);
      expect(LeafValidators.validateReminderTime(23, 59), isNull);
      expect(LeafValidators.validateReminderTime(-1, 0), isNotNull);
      expect(LeafValidators.validateReminderTime(24, 0), isNotNull);
      expect(LeafValidators.validateReminderTime(8, -1), isNotNull);
      expect(LeafValidators.validateReminderTime(8, 60), isNotNull);
    });
  });
}
