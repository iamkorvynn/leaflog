import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/fertilizer_logic.dart';
import 'package:leaflog/domain/models/fertilizer_records.dart';

FertilizerLogRecord _log(
  int id,
  DateTime appliedAt, {
  int plantId = 1,
  String productName = 'Plant Food',
  double concentrationMlPerL = 5.0,
  double volumeMl = 1000.0,
  double? n,
  double? p,
  double? k,
  String? note,
}) {
  return FertilizerLogRecord(
    id: id,
    plantId: plantId,
    appliedAt: appliedAt,
    productName: productName,
    concentrationMlPerL: concentrationMlPerL,
    volumeMl: volumeMl,
    nitrogenPct: n,
    phosphorusPct: p,
    potassiumPct: k,
    note: note,
  );
}

void main() {
  final now = DateTime(2026, 12, 24, 9, 0);

  test('FertilizerStrength storageKey, multiplier, and tryParse round-trip', () {
    for (final strength in FertilizerStrength.values) {
      expect(
        FertilizerStrength.tryParse(strength.storageKey),
        strength,
      );
      expect(strength.label, isNotEmpty);
      expect(strength.multiplierLabel, isNotEmpty);
    }
    expect(FertilizerStrength.quarter.multiplier, 0.25);
    expect(FertilizerStrength.half.multiplier, 0.5);
    expect(FertilizerStrength.full.multiplier, 1.0);
    expect(FertilizerStrength.doubleStrength.multiplier, 2.0);
    expect(FertilizerStrength.tryParse('DOUBLE'), FertilizerStrength.doubleStrength);
    expect(FertilizerStrength.tryParse('invalid'), isNull);
    expect(FertilizerStrength.tryParse(null), isNull);
  });

  test('doseMl scales concentration and water volume by strength and guards edges', () {
    expect(FertilizerLogic.doseMl(5.0, 2.0, FertilizerStrength.quarter), 2.5);
    expect(FertilizerLogic.doseMl(5.0, 2.0, FertilizerStrength.half), 5.0);
    expect(FertilizerLogic.doseMl(5.0, 2.0, FertilizerStrength.full), 10.0);
    expect(FertilizerLogic.doseMl(5.0, 2.0, FertilizerStrength.doubleStrength), 20.0);

    expect(FertilizerLogic.doseMl(0, 2.0, FertilizerStrength.full), 0.0);
    expect(FertilizerLogic.doseMl(-4.0, 2.0, FertilizerStrength.full), 0.0);
    expect(FertilizerLogic.doseMl(5.0, -1.0, FertilizerStrength.full), 0.0);
    expect(FertilizerLogic.doseMl(double.nan, 2.0, FertilizerStrength.full), 0.0);
    expect(
      FertilizerLogic.doseMl(5.0, double.infinity, FertilizerStrength.full),
      0.0,
    );
  });

  test('nutrientGrams approximates mass from mix volume, concentration, and pct', () {
    // 1000 mL mix at 5 mL/L = 5 mL concentrate (~5 g at 1 g/mL)
    // 10% N -> 0.5 g, 5% P -> 0.25 g
    expect(FertilizerLogic.nutrientGrams(1000, 5, 10), closeTo(0.5, 1e-9));
    expect(FertilizerLogic.nutrientGrams(2000, 2.5, 10), closeTo(0.5, 1e-9));
    expect(FertilizerLogic.nutrientGrams(500, 4, 20), closeTo(0.4, 1e-9));

    // Clamps pct > 100 and returns 0 for non-positive or non-finite inputs
    expect(FertilizerLogic.nutrientGrams(1000, 5, 150), closeTo(5.0, 1e-9));
    expect(FertilizerLogic.nutrientGrams(1000, 5, 0), 0.0);
    expect(FertilizerLogic.nutrientGrams(1000, 5, -10), 0.0);
    expect(FertilizerLogic.nutrientGrams(-100, 5, 10), 0.0);
    expect(FertilizerLogic.nutrientGrams(1000, double.nan, 10), 0.0);
  });

  test('totalNutrients handles partial and missing NPK values cleanly', () {
    final full = _log(
      1,
      now,
      concentrationMlPerL: 5,
      volumeMl: 1000,
      n: 10,
      p: 5,
      k: 5,
    );
    final totals = FertilizerLogic.totalNutrients(full);
    expect(totals.nitrogenG, closeTo(0.5, 1e-9));
    expect(totals.phosphorusG, closeTo(0.25, 1e-9));
    expect(totals.potassiumG, closeTo(0.25, 1e-9));
    expect(totals.totalG, closeTo(1.0, 1e-9));
    expect(totals.isEmpty, isFalse);
    expect(full.npkLabel, '10-5-5');

    final missing = _log(2, now, concentrationMlPerL: 5, volumeMl: 1000);
    final emptyTotals = FertilizerLogic.totalNutrients(missing);
    expect(emptyTotals.isEmpty, isTrue);
    expect(missing.hasNpk, isFalse);
    expect(missing.npkLabel, isNull);

    final partial = _log(3, now, n: 6.5, k: 3);
    expect(partial.hasNpk, isTrue);
    expect(partial.npkLabel, '6.5-0-3');
  });

  test('daysSinceLastFeed and isOverdueToFeed respect plant scoping and future dates', () {
    final logs = [
      _log(1, DateTime(2026, 12, 1), plantId: 1),
      _log(2, DateTime(2026, 12, 10), plantId: 1),
      _log(3, DateTime(2026, 12, 22), plantId: 2),
      _log(4, DateTime(2026, 12, 30), plantId: 3), // future date clamps to 0
    ];

    expect(FertilizerLogic.daysSinceLastFeed(logs, 1, now), 14);
    expect(FertilizerLogic.daysSinceLastFeed(logs, 2, now), 2);
    expect(FertilizerLogic.daysSinceLastFeed(logs, 3, now), 0);
    expect(FertilizerLogic.daysSinceLastFeed(logs, 99, now), isNull);

    expect(
      FertilizerLogic.isOverdueToFeed(logs, 1, intervalDays: 14, now: now),
      isFalse,
    );
    expect(
      FertilizerLogic.isOverdueToFeed(logs, 1, intervalDays: 13, now: now),
      isTrue,
    );
    expect(
      FertilizerLogic.isOverdueToFeed(logs, 99, intervalDays: 7, now: now),
      isFalse,
    );
    expect(
      FertilizerLogic.isOverdueToFeed(logs, 1, intervalDays: 0, now: now),
      isFalse,
    );
  });

  test('averageIntervalDays returns mean gap and null with fewer than two logs', () {
    final single = [_log(1, DateTime(2026, 12, 1), plantId: 1)];
    expect(FertilizerLogic.averageIntervalDays(single), isNull);
    expect(FertilizerLogic.averageIntervalDays(const []), isNull);

    final logs = [
      _log(1, DateTime(2026, 12, 1), plantId: 1),
      _log(2, DateTime(2026, 12, 15), plantId: 1), // +14d
      _log(3, DateTime(2026, 12, 23), plantId: 1), // +8d
      _log(4, DateTime(2026, 12, 20), plantId: 2), // other plant
    ];

    expect(FertilizerLogic.averageIntervalDays(logs, plantId: 1), closeTo(11.0, 1e-9));
    expect(FertilizerLogic.averageIntervalDays(logs, plantId: 2), isNull);
  });

  test('monthlyTotals groups chronologically and accumulates volume, dose, and NPK', () {
    final logs = [
      _log(1, DateTime(2026, 12, 5), plantId: 1, concentrationMlPerL: 4, volumeMl: 1000, n: 10, p: 5, k: 5),
      _log(2, DateTime(2026, 10, 12), plantId: 1, concentrationMlPerL: 5, volumeMl: 500, n: 8, p: 4, k: 4),
      _log(3, DateTime(2026, 12, 19), plantId: 1, concentrationMlPerL: 2, volumeMl: 1500, n: 10, p: 5, k: 5),
      _log(4, DateTime(2026, 12, 20), plantId: 2, concentrationMlPerL: 5, volumeMl: 1000),
    ];

    final forPlant1 = FertilizerLogic.monthlyTotals(logs, plantId: 1);
    expect(forPlant1.length, 2);

    expect(forPlant1[0].month, DateTime(2026, 10));
    expect(forPlant1[0].count, 1);
    expect(forPlant1[0].totalVolumeMl, closeTo(500, 1e-9));
    expect(forPlant1[0].totalConcentrateMl, closeTo(2.5, 1e-9));
    expect(forPlant1[0].nutrients.nitrogenG, closeTo(0.2, 1e-9));

    expect(forPlant1[1].month, DateTime(2026, 12));
    expect(forPlant1[1].count, 2);
    expect(forPlant1[1].totalVolumeMl, closeTo(2500, 1e-9));
    // 4 mL + 3 mL concentrate
    expect(forPlant1[1].totalConcentrateMl, closeTo(7.0, 1e-9));
    expect(forPlant1[1].nutrients.nitrogenG, closeTo(0.7, 1e-9));
  });

  test('validateMix returns specific errors for invalid inputs and empty map when valid', () {
    final valid = FertilizerLogic.validateMix(
      productName: 'Liquid Bio Grow',
      concentrationMlPerL: 3.5,
      volumeMl: 1000,
      nitrogenPct: 4,
      phosphorusPct: 3,
      potassiumPct: 6,
    );
    expect(valid, isEmpty);

    final invalid = FertilizerLogic.validateMix(
      productName: '   ',
      concentrationMlPerL: 0,
      volumeMl: -50,
      waterLiters: 0,
      nitrogenPct: 120,
      phosphorusPct: -1,
      potassiumPct: double.nan,
    );
    expect(invalid.keys, containsAll([
      'productName',
      'concentrationMlPerL',
      'volumeMl',
      'waterLiters',
      'nitrogenPct',
      'phosphorusPct',
      'potassiumPct',
    ]));

    final calcOnly = FertilizerLogic.validateMix(
      concentrationMlPerL: 5,
      requireProductName: false,
    );
    expect(calcOnly, isEmpty);
  });

  test('recommendedStrength follows seasonal growth cycle across both hemispheres', () {
    // Northern hemisphere
    expect(FertilizerLogic.recommendedStrength(1), FertilizerStrength.quarter);
    expect(FertilizerLogic.recommendedStrength(3), FertilizerStrength.half);
    expect(FertilizerLogic.recommendedStrength(5), FertilizerStrength.full);
    expect(FertilizerLogic.recommendedStrength(9), FertilizerStrength.half);
    expect(FertilizerLogic.recommendedStrength(12), FertilizerStrength.quarter);

    // Southern hemisphere (shifted 6 months)
    expect(
      FertilizerLogic.recommendedStrength(1, hemisphere: 'southern'),
      FertilizerStrength.full,
    );
    expect(
      FertilizerLogic.recommendedStrength(6, hemisphere: 'southern'),
      FertilizerStrength.quarter,
    );
    expect(
      FertilizerLogic.recommendedStrength(10, hemisphere: 'southern'),
      FertilizerStrength.full,
    );
  });
}
