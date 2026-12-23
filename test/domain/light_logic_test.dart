import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/light_logic.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/light_records.dart';
import 'package:leaflog/domain/models/plant_records.dart';

PlantRecord _makePlant({
  int id = 1,
  String name = 'Monstera',
  LightLevel lightLevel = LightLevel.brightIndirect,
}) {
  final ts = DateTime(2026, 12, 1);
  return PlantRecord(
    id: id,
    name: name,
    lightLevel: lightLevel,
    waterIntervalDays: 7,
    createdAt: ts,
    updatedAt: ts,
  );
}

LightLogRecord _makeLog({
  required int id,
  int plantId = 1,
  required DateTime recordedAt,
  required double hours,
  int? lux,
  String? location,
  String? note,
}) {
  return LightLogRecord(
    id: id,
    plantId: plantId,
    recordedAt: recordedAt,
    hoursOfLight: hours,
    intensityLux: lux,
    location: location,
    note: note,
  );
}

void main() {
  test('LightAdequacy enum round-trips storage keys and rejects unknown values', () {
    for (final value in LightAdequacy.values) {
      expect(LightAdequacy.fromStorageKey(value.storageKey), value);
      expect(LightAdequacy.tryParse(value.storageKey), value);
      expect(value.label.isNotEmpty, isTrue);
      expect(value.description.isNotEmpty, isTrue);
    }
    expect(LightAdequacy.tryParse('tooLow'), LightAdequacy.tooLow);
    expect(LightAdequacy.tryParse('tooHigh'), LightAdequacy.tooHigh);
    expect(LightAdequacy.tryParse('invalid'), isNull);
    expect(LightAdequacy.tryParse(null), isNull);
    expect(
      () => LightAdequacy.fromStorageKey('bogus'),
      throwsFormatException,
    );
  });

  test('targetHoursRange returns documented bands for every LightLevel', () {
    final low = LightLogic.targetHoursRange(LightLevel.low);
    expect(low.minHours, 2);
    expect(low.maxHours, 4);
    expect(low.label, '2–4 h');

    final med = LightLogic.targetHoursRange(LightLevel.medium);
    expect(med.minHours, 4);
    expect(med.maxHours, 6);

    final bright = LightLogic.targetHoursRange(LightLevel.brightIndirect);
    expect(bright.minHours, 6);
    expect(bright.maxHours, 8);
    expect(bright.midpoint, 7);

    final direct = LightLogic.targetHoursRange(LightLevel.direct);
    expect(direct.minHours, 6);
    expect(direct.maxHours, 10);
  });

  test('adequacyFor checks inclusive boundaries and rejects invalid numbers', () {
    expect(LightLogic.adequacyFor(1.5, LightLevel.low), LightAdequacy.tooLow);
    expect(LightLogic.adequacyFor(2.0, LightLevel.low), LightAdequacy.adequate);
    expect(LightLogic.adequacyFor(4.0, LightLevel.low), LightAdequacy.adequate);
    expect(LightLogic.adequacyFor(4.5, LightLevel.low), LightAdequacy.tooHigh);

    expect(
      LightLogic.adequacyFor(5.9, LightLevel.brightIndirect),
      LightAdequacy.tooLow,
    );
    expect(
      LightLogic.adequacyFor(6.0, LightLevel.brightIndirect),
      LightAdequacy.adequate,
    );
    expect(
      LightLogic.adequacyFor(8.0, LightLevel.brightIndirect),
      LightAdequacy.adequate,
    );
    expect(
      LightLogic.adequacyFor(8.5, LightLevel.brightIndirect),
      LightAdequacy.tooHigh,
    );

    expect(
      LightLogic.adequacyFor(-1.0, LightLevel.direct),
      LightAdequacy.unknown,
    );
    expect(
      LightLogic.adequacyFor(double.nan, LightLevel.direct),
      LightAdequacy.unknown,
    );
    expect(
      LightLogic.adequacyFor(double.infinity, LightLevel.direct),
      LightAdequacy.unknown,
    );
  });

  test('averageHours sums same-day entries, respects window, and skips future logs', () {
    final now = DateTime(2026, 12, 24, 10, 0);
    final logs = [
      // Morning + afternoon on same day -> 7.0 h total
      _makeLog(id: 1, recordedAt: DateTime(2026, 12, 24, 8), hours: 3.0),
      _makeLog(id: 2, recordedAt: DateTime(2026, 12, 24, 15), hours: 4.0),
      // 2 days ago -> 5.0 h
      _makeLog(id: 3, recordedAt: DateTime(2026, 12, 22), hours: 5.0),
      // 7 days ago -> outside trailing 7-day window (0..6 inclusive)
      _makeLog(id: 4, recordedAt: DateTime(2026, 12, 17), hours: 12.0),
      // Future log -> excluded
      _makeLog(id: 5, recordedAt: DateTime(2026, 12, 26), hours: 15.0),
    ];

    expect(LightLogic.averageHours(logs, days: 7, now: now), closeTo(6.0, 0.001));
    expect(LightLogic.averageHours(logs, days: 1, now: now), closeTo(7.0, 0.001));
    expect(LightLogic.averageHours(const [], days: 7, now: now), isNull);
    expect(LightLogic.averageHours(logs, days: 0, now: now), isNull);
  });

  test('adequacySummary counts states, computes percentage, and filters to plant', () {
    final plant = _makePlant(id: 1, lightLevel: LightLevel.medium); // 4..6 h
    final now = DateTime(2026, 12, 24);
    final logs = [
      _makeLog(id: 1, plantId: 1, recordedAt: DateTime(2026, 12, 24), hours: 5.0),
      _makeLog(id: 2, plantId: 1, recordedAt: DateTime(2026, 12, 23), hours: 4.5),
      _makeLog(id: 3, plantId: 1, recordedAt: DateTime(2026, 12, 22), hours: 2.0),
      _makeLog(id: 4, plantId: 1, recordedAt: DateTime(2026, 12, 21), hours: 8.5),
      // Belongs to another plant -> ignored
      _makeLog(id: 5, plantId: 2, recordedAt: DateTime(2026, 12, 24), hours: 1.0),
    ];

    final summary = LightLogic.adequacySummary(logs, plant, now: now);
    expect(summary.totalCount, 4);
    expect(summary.adequateCount, 2);
    expect(summary.tooLowCount, 1);
    expect(summary.tooHighCount, 1);
    expect(summary.unknownCount, 0);
    expect(summary.percentAdequate, closeTo(50.0, 0.001));
    expect(summary.dominantAdequacy, LightAdequacy.adequate);
    expect(summary.averageHours, closeTo(5.0, 0.001));
    expect(summary.streakDays, 2);

    final emptySummary = LightLogic.adequacySummary(const [], plant, now: now);
    expect(emptySummary.totalCount, 0);
    expect(emptySummary.percentAdequate, 0);
    expect(emptySummary.dominantAdequacy, LightAdequacy.unknown);
    expect(emptySummary.streakDays, 0);
  });

  test('streakOfAdequateDays handles yesterday anchor, gaps, and inadequate days', () {
    final now = DateTime(2026, 12, 24);
    final activeFromYesterday = [
      _makeLog(id: 1, recordedAt: DateTime(2026, 12, 23), hours: 7.0),
      _makeLog(id: 2, recordedAt: DateTime(2026, 12, 22), hours: 6.5),
      _makeLog(id: 3, recordedAt: DateTime(2026, 12, 21), hours: 8.0),
      // Gap on Dec 20
      _makeLog(id: 4, recordedAt: DateTime(2026, 12, 19), hours: 7.0),
    ];
    expect(
      LightLogic.streakOfAdequateDays(
        activeFromYesterday,
        LightLevel.brightIndirect,
        now: now,
      ),
      3,
    );

    final brokenToday = [
      _makeLog(id: 1, recordedAt: DateTime(2026, 12, 24), hours: 2.0),
      _makeLog(id: 2, recordedAt: DateTime(2026, 12, 23), hours: 7.0),
    ];
    // Today is logged as tooLow, but yesterday was adequate -> streak stays 1
    // because only adequateDays set is walked starting from yesterday.
    expect(
      LightLogic.streakOfAdequateDays(
        brokenToday,
        LightLevel.brightIndirect,
        now: now,
      ),
      1,
    );

    final staleStreak = [
      _makeLog(id: 1, recordedAt: DateTime(2026, 12, 20), hours: 7.0),
      _makeLog(id: 2, recordedAt: DateTime(2026, 12, 19), hours: 7.0),
    ];
    expect(
      LightLogic.streakOfAdequateDays(
        staleStreak,
        LightLevel.brightIndirect,
        now: now,
      ),
      0,
    );
  });

  test('luxCategory classifies illuminance thresholds accurately', () {
    expect(LightLogic.luxCategory(null), 'Not measured');
    expect(LightLogic.luxCategory(-10), 'Not measured');
    expect(LightLogic.luxCategory(0), 'Very low');
    expect(LightLogic.luxCategory(499), 'Very low');
    expect(LightLogic.luxCategory(500), 'Low');
    expect(LightLogic.luxCategory(999), 'Low');
    expect(LightLogic.luxCategory(1000), 'Medium');
    expect(LightLogic.luxCategory(2499), 'Medium');
    expect(LightLogic.luxCategory(2500), 'Bright indirect');
    expect(LightLogic.luxCategory(9999), 'Bright indirect');
    expect(LightLogic.luxCategory(10000), 'Very bright');
    expect(LightLogic.luxCategory(24999), 'Very bright');
    expect(LightLogic.luxCategory(25000), 'Direct sun');
    expect(LightLogic.luxCategory(80000), 'Direct sun');
  });

  test('recommendation returns non-empty guidance mentioning target range for all combinations', () {
    for (final level in LightLevel.values) {
      final rangeLabel = LightLogic.targetHoursRange(level).label;
      for (final adequacy in LightAdequacy.values) {
        final text = LightLogic.recommendation(adequacy, level);
        expect(text.isNotEmpty, isTrue);
        expect(text.contains(rangeLabel), isTrue);
      }
    }
  });

  test('weeklyHours creates chronological ISO-week buckets including empty weeks', () {
    // Dec 24, 2026 is a Thursday; ISO week starts Monday Dec 21.
    final now = DateTime(2026, 12, 24);
    final logs = [
      _makeLog(id: 1, recordedAt: DateTime(2026, 12, 21), hours: 6.0),
      _makeLog(id: 2, recordedAt: DateTime(2026, 12, 23), hours: 8.0),
      // Previous week (starts Dec 14)
      _makeLog(id: 3, recordedAt: DateTime(2026, 12, 16), hours: 5.0),
      // Older week outside 4-week window
      _makeLog(id: 4, recordedAt: DateTime(2026, 11, 1), hours: 9.0),
    ];

    final buckets = LightLogic.weeklyHours(logs, weeks: 4, now: now);
    expect(buckets.length, 4);
    expect(buckets.first.entryCount, 0);
    expect(buckets.first.totalHours, 0);
    expect(buckets[1].entryCount, 0);

    final prevWeek = buckets[2];
    expect(prevWeek.weekStart, DateTime(2026, 12, 14));
    expect(prevWeek.entryCount, 1);
    expect(prevWeek.totalHours, closeTo(5.0, 0.001));
    expect(prevWeek.averageDailyHours, closeTo(5.0, 0.001));

    final currentWeek = buckets[3];
    expect(currentWeek.weekStart, DateTime(2026, 12, 21));
    expect(currentWeek.entryCount, 2);
    expect(currentWeek.totalHours, closeTo(14.0, 0.001));
    expect(currentWeek.averageDailyHours, closeTo(7.0, 0.001));
  });

  test('validateLog flags invalid hours, lux, location, and note bounds', () {
    expect(
      LightLogic.validateLog(
        hoursOfLight: 6.5,
        intensityLux: 4500,
        location: 'East window',
        note: 'Clear morning',
      ),
      isEmpty,
    );

    final bad = LightLogic.validateLog(
      hoursOfLight: 18.0,
      intensityLux: -5,
      location: 'x' * (LightLogic.maxLocationLength + 1),
      note: 'n' * (LightLogic.maxNoteLength + 1),
    );
    expect(bad.containsKey('hoursOfLight'), isTrue);
    expect(bad.containsKey('intensityLux'), isTrue);
    expect(bad.containsKey('location'), isTrue);
    expect(bad.containsKey('note'), isTrue);

    expect(
      LightLogic.validateLog(hoursOfLight: null).containsKey('hoursOfLight'),
      isTrue,
    );
  });
}
