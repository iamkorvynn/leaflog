import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/weather_logic.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';
import 'package:leaflog/domain/models/weather_records.dart';

WeatherEntryRecord _entry({
  required int id,
  required DateTime recordedAt,
  WeatherCondition condition = WeatherCondition.cloudy,
  double? tempC,
  int? humidityPct,
  double? rainfallMm,
  String? note,
}) {
  return WeatherEntryRecord(
    id: id,
    recordedAt: recordedAt,
    condition: condition,
    tempC: tempC,
    humidityPct: humidityPct,
    rainfallMm: rainfallMm,
    note: note,
  );
}

void main() {
  final now = DateTime(2026, 12, 24, 9, 0);

  group('WeatherCondition', () {
    test('round-trips storage keys and rejects unknown values', () {
      for (final value in WeatherCondition.values) {
        expect(WeatherCondition.fromStorageKey(value.storageKey), value);
        expect(WeatherCondition.tryParse(value.name.toUpperCase()), value);
      }
      expect(WeatherCondition.tryParse('hail'), isNull);
      expect(WeatherCondition.tryParse(null), isNull);
      expect(
        () => WeatherCondition.fromStorageKey('foggy'),
        throwsFormatException,
      );
    });
  });

  group('WeatherLogic staleness and empty state', () {
    test('empty list is stale and yields zero adjustment with reason', () {
      expect(WeatherLogic.isStale(const [], now: now), isTrue);
      expect(WeatherLogic.daysSinceLastEntry(const [], now: now), isNull);

      final adj = WeatherLogic.wateringAdjustment(const [], now: now);
      expect(adj.isStale, isTrue);
      expect(adj.days, 0);
      expect(adj.reasons, isNotEmpty);
    });

    test('entry 3 days old is stale while 2 days old is fresh', () {
      final threeDaysOld = [
        _entry(
          id: 1,
          recordedAt: DateTime(2026, 12, 21),
          condition: WeatherCondition.rainy,
          rainfallMm: 12,
        ),
      ];
      expect(WeatherLogic.isStale(threeDaysOld, now: now), isTrue);
      expect(WeatherLogic.wateringAdjustmentDays(threeDaysOld, now: now), 0);

      final twoDaysOld = [
        _entry(
          id: 2,
          recordedAt: DateTime(2026, 12, 22),
          condition: WeatherCondition.rainy,
          rainfallMm: 12,
        ),
      ];
      expect(WeatherLogic.isStale(twoDaysOld, now: now), isFalse);
      expect(WeatherLogic.wateringAdjustmentDays(twoDaysOld, now: now), 2);
    });

    test('ignores future-dated entries', () {
      final entries = [
        _entry(
          id: 1,
          recordedAt: DateTime(2026, 12, 25),
          condition: WeatherCondition.rainy,
          rainfallMm: 20,
        ),
      ];
      expect(WeatherLogic.isStale(entries, now: now), isTrue);
      expect(WeatherLogic.wateringAdjustmentDays(entries, now: now), 0);
      expect(WeatherLogic.summarizeWeather(entries, now: now).entryCount, 0);
    });
  });

  group('WeatherLogic wateringAdjustment', () {
    test('heavy rain (>=5mm in last 2 days) adds +2 without double-counting rainy', () {
      final entries = [
        _entry(
          id: 1,
          recordedAt: DateTime(2026, 12, 24),
          condition: WeatherCondition.rainy,
          rainfallMm: 2.5,
        ),
        _entry(
          id: 2,
          recordedAt: DateTime(2026, 12, 22),
          condition: WeatherCondition.rainy,
          rainfallMm: 2.5,
        ),
      ];

      final adj = WeatherLogic.wateringAdjustment(entries, now: now);
      expect(adj.days, 2);
      expect(adj.isStale, isFalse);
      expect(adj.reasons.any((r) => r.contains('Heavy rain')), isTrue);
    });

    test('rainy condition below 5mm adds +1', () {
      final entries = [
        _entry(
          id: 1,
          recordedAt: DateTime(2026, 12, 23),
          condition: WeatherCondition.rainy,
          rainfallMm: 2.0,
        ),
      ];

      final adj = WeatherLogic.wateringAdjustment(entries, now: now);
      expect(adj.days, 1);
      expect(adj.reasons.any((r) => r.contains('rainy conditions')), isTrue);
    });

    test('humidity >=75 adds +1, <=30 subtracts -1, temp thresholds apply exactly', () {
      expect(
        WeatherLogic.wateringAdjustmentDays(
          [_entry(id: 1, recordedAt: now, humidityPct: 75)],
          now: now,
        ),
        1,
      );
      expect(
        WeatherLogic.wateringAdjustmentDays(
          [_entry(id: 2, recordedAt: now, humidityPct: 30)],
          now: now,
        ),
        -1,
      );
      expect(
        WeatherLogic.wateringAdjustmentDays(
          [_entry(id: 3, recordedAt: now, tempC: 30.0)],
          now: now,
        ),
        -1,
      );
      expect(
        WeatherLogic.wateringAdjustmentDays(
          [_entry(id: 4, recordedAt: now, tempC: 10.0)],
          now: now,
        ),
        1,
      );
    });

    test('dry + hot combo subtracts -1 and stacks with temp >=30', () {
      final entries = [
        _entry(
          id: 1,
          recordedAt: DateTime(2026, 12, 23),
          condition: WeatherCondition.dry,
          tempC: 28,
        ),
        _entry(
          id: 2,
          recordedAt: DateTime(2026, 12, 24),
          condition: WeatherCondition.hot,
          tempC: 31,
        ),
      ];

      final adj = WeatherLogic.wateringAdjustment(entries, now: now);
      expect(adj.days, -2);
      expect(adj.reasons.any((r) => r.contains('Dry and hot')), isTrue);
      expect(adj.reasons.any((r) => r.contains('Warm temperature')), isTrue);
    });

    test('windy speeds evaporation unless heavy rain already occurred', () {
      final windyOnly = [
        _entry(id: 1, recordedAt: now, condition: WeatherCondition.windy),
      ];
      expect(WeatherLogic.wateringAdjustmentDays(windyOnly, now: now), -1);

      final windyAndRain = [
        _entry(
          id: 1,
          recordedAt: now,
          condition: WeatherCondition.rainy,
          rainfallMm: 6.0,
        ),
        _entry(
          id: 2,
          recordedAt: DateTime(2026, 12, 23),
          condition: WeatherCondition.windy,
        ),
      ];
      expect(WeatherLogic.wateringAdjustmentDays(windyAndRain, now: now), 2);
    });

    test('clamps extreme positive and negative sums to -2..+3', () {
      final extremeWetCold = [
        _entry(
          id: 1,
          recordedAt: now,
          condition: WeatherCondition.rainy,
          rainfallMm: 10.0,
          humidityPct: 85,
          tempC: 6.0,
        ),
      ];
      final pos = WeatherLogic.wateringAdjustment(extremeWetCold, now: now);
      expect(pos.days, 3);
      expect(pos.reasons.any((r) => r.contains('Clamped to +3d')), isTrue);

      final extremeHotDryWindy = [
        _entry(
          id: 2,
          recordedAt: now,
          condition: WeatherCondition.hot,
          tempC: 36.0,
          humidityPct: 20,
        ),
        _entry(
          id: 3,
          recordedAt: DateTime(2026, 12, 23),
          condition: WeatherCondition.dry,
        ),
        _entry(
          id: 4,
          recordedAt: DateTime(2026, 12, 22),
          condition: WeatherCondition.windy,
        ),
      ];
      final neg = WeatherLogic.wateringAdjustment(extremeHotDryWindy, now: now);
      expect(neg.days, -2);
      expect(neg.reasons.any((r) => r.contains('Clamped to -2d')), isTrue);
    });
  });

  group('WeatherLogic forecastForPlant and summarizeWeather', () {
    test('forecastForPlant shifts effective due date honoring snooze', () {
      final plant = PlantRecord(
        id: 1,
        name: 'Monstera',
        lightLevel: LightLevel.brightIndirect,
        waterIntervalDays: 7,
        createdAt: DateTime(2026, 12, 1),
        updatedAt: DateTime(2026, 12, 1),
      );
      final regularSchedule = CareScheduleRecord(
        id: 10,
        plantId: 1,
        actionType: CareActionType.water,
        intervalDays: 7,
        nextDueAt: DateTime(2026, 12, 26),
      );
      final snoozedSchedule = CareScheduleRecord(
        id: 11,
        plantId: 1,
        actionType: CareActionType.water,
        intervalDays: 7,
        nextDueAt: DateTime(2026, 12, 26),
        snoozedUntil: DateTime(2026, 12, 27),
      );
      final rainy = [
        _entry(
          id: 1,
          recordedAt: now,
          condition: WeatherCondition.rainy,
          rainfallMm: 7.5,
        ),
      ];

      final regular = WeatherLogic.forecastForPlant(
        plant,
        regularSchedule,
        rainy,
        now: now,
      );
      expect(regular.adjustmentDays, 2);
      expect(regular.baseDueDate, DateTime(2026, 12, 26));
      expect(regular.adjustedDueDate, DateTime(2026, 12, 28));
      expect(regular.explanation, contains('Monstera'));

      final snoozed = WeatherLogic.forecastForPlant(
        plant,
        snoozedSchedule,
        rainy,
        now: now,
      );
      expect(snoozed.baseDueDate, DateTime(2026, 12, 27));
      expect(snoozed.adjustedDueDate, DateTime(2026, 12, 29));
    });

    test('summarizeWeather computes 7-day averages, total rain, and dominant condition', () {
      final entries = [
        _entry(
          id: 1,
          recordedAt: DateTime(2026, 12, 24),
          condition: WeatherCondition.rainy,
          tempC: 16,
          humidityPct: 80,
          rainfallMm: 4.0,
        ),
        _entry(
          id: 2,
          recordedAt: DateTime(2026, 12, 22),
          condition: WeatherCondition.sunny,
          tempC: 24,
          humidityPct: 60,
          rainfallMm: 0.0,
        ),
        _entry(
          id: 3,
          recordedAt: DateTime(2026, 12, 20),
          condition: WeatherCondition.rainy,
          tempC: 20,
          humidityPct: 70,
          rainfallMm: 2.5,
        ),
        // Outside 7-day window (diff == 7).
        _entry(
          id: 4,
          recordedAt: DateTime(2026, 12, 17),
          condition: WeatherCondition.dry,
          tempC: 35,
          humidityPct: 20,
          rainfallMm: 99.0,
        ),
      ];

      final summary = WeatherLogic.summarizeWeather(entries, now: now);
      expect(summary.entryCount, 3);
      expect(summary.avgTempC, closeTo(20.0, 0.001));
      expect(summary.avgHumidityPct, closeTo(70.0, 0.001));
      expect(summary.totalRainfallMm, closeTo(6.5, 0.001));
      expect(summary.dominantCondition, WeatherCondition.rainy);
      expect(summary.isStale, isFalse);
      expect(summary.daysSinceLastEntry, 0);
    });

    test('summarizeWeather breaks dominant condition tie in favor of newest entry', () {
      final entries = [
        _entry(
          id: 1,
          recordedAt: DateTime(2026, 12, 22),
          condition: WeatherCondition.sunny,
        ),
        _entry(
          id: 2,
          recordedAt: DateTime(2026, 12, 24),
          condition: WeatherCondition.windy,
        ),
      ];
      final summary = WeatherLogic.summarizeWeather(entries, now: now);
      expect(summary.dominantCondition, WeatherCondition.windy);
    });
  });
}
