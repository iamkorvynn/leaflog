import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/models/app_preferences.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/units.dart';

void main() {
  group('CareActionType', () {
    test('storage keys round-trip cleanly', () {
      for (final action in CareActionType.values) {
        expect(CareActionType.fromStorageKey(action.storageKey), action);
        expect(CareActionType.tryParse(action.storageKey.toUpperCase()), action);
        expect(CareActionType.tryParse('  ${action.storageKey}  '), action);
      }
    });

    test('fromStorageKey throws FormatException on unknown value', () {
      expect(() => CareActionType.fromStorageKey('sing'), throwsFormatException);
    });

    test('tryParse returns null for null or unknown values', () {
      expect(CareActionType.tryParse(null), isNull);
      expect(CareActionType.tryParse(''), isNull);
      expect(CareActionType.tryParse('trim'), isNull);
    });

    test('labels, past tense, and group headings are non-empty', () {
      for (final action in CareActionType.values) {
        expect(action.label.isNotEmpty, isTrue);
        expect(action.pastTense.isNotEmpty, isTrue);
        expect(action.groupHeading.isNotEmpty, isTrue);
        expect(action.defaultIntervalDays, greaterThan(0));
      }
    });

    test('fertilize group heading is Feed', () {
      expect(CareActionType.fertilize.groupHeading, 'Feed');
    });

    test('sortOrder places water first and repot last', () {
      final sorted = CareActionType.values.toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      expect(sorted.first, CareActionType.water);
      expect(sorted.last, CareActionType.repot);
    });
  });

  group('LightLevel', () {
    test('storage keys round-trip case-insensitively', () {
      for (final level in LightLevel.values) {
        expect(LightLevel.fromStorageKey(level.storageKey), level);
        expect(LightLevel.tryParse(level.storageKey.toUpperCase()), level);
      }
    });

    test('fromStorageKey throws on invalid input', () {
      expect(() => LightLevel.fromStorageKey('neon'), throwsFormatException);
    });

    test('tryParse returns null for unknown input', () {
      expect(LightLevel.tryParse(null), isNull);
      expect(LightLevel.tryParse('uv'), isNull);
    });

    test('every level has label, shortLabel, and description', () {
      for (final level in LightLevel.values) {
        expect(level.label.isNotEmpty, isTrue);
        expect(level.shortLabel.isNotEmpty, isTrue);
        expect(level.description.length, greaterThan(10));
      }
    });
  });

  group('DueStatus', () {
    test('isActionableNow is true only for overdue and dueToday', () {
      expect(DueStatus.overdue.isActionableNow, isTrue);
      expect(DueStatus.dueToday.isActionableNow, isTrue);
      expect(DueStatus.dueSoon.isActionableNow, isFalse);
      expect(DueStatus.upcoming.isActionableNow, isFalse);
      expect(DueStatus.snoozed.isActionableNow, isFalse);
      expect(DueStatus.disabled.isActionableNow, isFalse);
    });

    test('urgencyRank strictly orders severity', () {
      expect(DueStatus.overdue.urgencyRank, lessThan(DueStatus.dueToday.urgencyRank));
      expect(DueStatus.dueToday.urgencyRank, lessThan(DueStatus.dueSoon.urgencyRank));
      expect(DueStatus.dueSoon.urgencyRank, lessThan(DueStatus.snoozed.urgencyRank));
      expect(DueStatus.snoozed.urgencyRank, lessThan(DueStatus.upcoming.urgencyRank));
      expect(DueStatus.upcoming.urgencyRank, lessThan(DueStatus.disabled.urgencyRank));
    });

    test('every status has a non-empty label', () {
      for (final status in DueStatus.values) {
        expect(status.label.isNotEmpty, isTrue);
      }
    });
  });

  group('AppThemeChoice', () {
    test('round-trips and rejects invalid keys', () {
      for (final mode in AppThemeChoice.values) {
        expect(AppThemeChoice.fromStorageKey(mode.storageKey), mode);
        expect(AppThemeChoice.tryParse(mode.name.toUpperCase()), mode);
        expect(mode.label.isNotEmpty, isTrue);
      }
      expect(AppThemeChoice.tryParse(null), isNull);
      expect(AppThemeChoice.tryParse('sepia'), isNull);
      expect(() => AppThemeChoice.fromStorageKey('neon'), throwsFormatException);
    });
  });

  group('UnitSystem & UnitConverter', () {
    test('UnitSystem parsing and labels', () {
      expect(UnitSystem.fromStorageKey('metric'), UnitSystem.metric);
      expect(UnitSystem.fromStorageKey('IMPERIAL'), UnitSystem.imperial);
      expect(UnitSystem.tryParse('unknown'), isNull);
      expect(UnitSystem.tryParse(null), isNull);
      expect(() => UnitSystem.fromStorageKey('cubits'), throwsFormatException);
      expect(UnitSystem.metric.lengthSuffix, 'cm');
      expect(UnitSystem.imperial.lengthSuffix, 'in');
      expect(UnitSystem.metric.tempSuffix, '°C');
      expect(UnitSystem.imperial.tempSuffix, '°F');
    });

    test('cmToInches and inchesToCm round-trip', () {
      expect(UnitConverter.cmToInches(2.54), closeTo(1.0, 0.0001));
      expect(UnitConverter.inchesToCm(10), closeTo(25.4, 0.0001));
      expect(UnitConverter.inchesToCm(UnitConverter.cmToInches(42.5)), closeTo(42.5, 0.0001));
    });

    test('cToF and fToC convert freezing, boiling, and room temps', () {
      expect(UnitConverter.cToF(0), closeTo(32, 0.0001));
      expect(UnitConverter.cToF(100), closeTo(212, 0.0001));
      expect(UnitConverter.cToF(20), closeTo(68, 0.0001));
      expect(UnitConverter.fToC(68), closeTo(20, 0.0001));
      expect(UnitConverter.fToC(-40), closeTo(-40, 0.0001));
    });

    test('lengthFromCm/ToCm respect unit system', () {
      expect(UnitConverter.lengthFromCm(30, UnitSystem.metric), 30);
      expect(UnitConverter.lengthFromCm(25.4, UnitSystem.imperial), closeTo(10, 0.001));
      expect(UnitConverter.lengthToCm(30, UnitSystem.metric), 30);
      expect(UnitConverter.lengthToCm(10, UnitSystem.imperial), closeTo(25.4, 0.001));
    });

    test('tempFromC/ToC respect unit system', () {
      expect(UnitConverter.tempFromC(22, UnitSystem.metric), 22);
      expect(UnitConverter.tempFromC(20, UnitSystem.imperial), closeTo(68, 0.001));
      expect(UnitConverter.tempToC(22, UnitSystem.metric), 22);
      expect(UnitConverter.tempToC(68, UnitSystem.imperial), closeTo(20, 0.001));
    });

    test('formatLength trims unnecessary trailing zeros', () {
      expect(UnitConverter.formatLength(20.0, UnitSystem.metric), '20 cm');
      expect(UnitConverter.formatLength(20.5, UnitSystem.metric), '20.5 cm');
      expect(UnitConverter.formatLength(25.4, UnitSystem.imperial), '10 in');
    });

    test('formatLengthDelta prefixes positive changes with plus sign', () {
      expect(UnitConverter.formatLengthDelta(4.5, UnitSystem.metric), '+4.5 cm');
      expect(UnitConverter.formatLengthDelta(-2.0, UnitSystem.metric), '-2 cm');
      expect(UnitConverter.formatLengthDelta(0.0, UnitSystem.metric), '0 cm');
      expect(UnitConverter.formatLengthDelta(2.54, UnitSystem.imperial), '+1 in');
    });

    test('formatTemp formats metric and imperial cleanly', () {
      expect(UnitConverter.formatTemp(21.0, UnitSystem.metric), '21°C');
      expect(UnitConverter.formatTemp(21.5, UnitSystem.metric), '21.5°C');
      expect(UnitConverter.formatTemp(20.0, UnitSystem.imperial), '68°F');
    });
  });
}
