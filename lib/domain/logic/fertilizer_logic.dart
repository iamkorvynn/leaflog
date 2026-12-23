import 'dart:math' as math;

import '../models/fertilizer_records.dart';
import 'date_utils.dart';

/// Estimated macronutrient mass delivered in grams.
class NutrientTotals {
  const NutrientTotals({
    required this.nitrogenG,
    required this.phosphorusG,
    required this.potassiumG,
  });

  static const zero = NutrientTotals(
    nitrogenG: 0,
    phosphorusG: 0,
    potassiumG: 0,
  );

  final double nitrogenG;
  final double phosphorusG;
  final double potassiumG;

  double get totalG => nitrogenG + phosphorusG + potassiumG;

  bool get isEmpty => totalG <= 0.000001;

  NutrientTotals operator +(NutrientTotals other) => NutrientTotals(
        nitrogenG: nitrogenG + other.nitrogenG,
        phosphorusG: phosphorusG + other.phosphorusG,
        potassiumG: potassiumG + other.potassiumG,
      );
}

/// Aggregated fertilizer totals for a single calendar month.
class MonthlyFertilizerTotal {
  const MonthlyFertilizerTotal({
    required this.month,
    required this.count,
    required this.totalVolumeMl,
    required this.totalConcentrateMl,
    required this.nutrients,
  });

  /// First day of the calendar month (`DateTime(year, month)`).
  final DateTime month;
  final int count;
  final double totalVolumeMl;
  final double totalConcentrateMl;
  final NutrientTotals nutrients;
}

/// Pure calculators, summaries, and validators for fertilizer mixing & logs.
abstract final class FertilizerLogic {
  static const double maxWaterLiters = 100.0;
  static const double maxConcentrationMlPerL = 500.0;
  static const double maxVolumeMl = 100000.0;

  /// Computes the volume of fertilizer concentrate (in mL) to mix into
  /// [waterLiters] of water at [concentrationMlPerL] scaled by [strength].
  ///
  /// Returns `0.0` when either numeric input is non-finite or non-positive.
  static double doseMl(
    double concentrationMlPerL,
    double waterLiters,
    FertilizerStrength strength,
  ) {
    if (!concentrationMlPerL.isFinite ||
        !waterLiters.isFinite ||
        concentrationMlPerL <= 0 ||
        waterLiters <= 0) {
      return 0.0;
    }
    return concentrationMlPerL * waterLiters * strength.multiplier;
  }

  /// Computes the concentrate volume (in mL) contained inside a diluted mix.
  static double concentrateMl(double volumeMl, double concentrationMlPerL) {
    if (!volumeMl.isFinite ||
        !concentrationMlPerL.isFinite ||
        volumeMl <= 0 ||
        concentrationMlPerL <= 0) {
      return 0.0;
    }
    return (volumeMl / 1000.0) * concentrationMlPerL;
  }

  /// Estimates nutrient mass in grams delivered by a diluted liquid mix.
  ///
  /// Approximation: treats liquid fertilizer concentrate density as `1.0 g/mL`
  /// (common rule of thumb for water-based NPK concentrates on bottle labels):
  ///
  /// `concentrateMl = (volumeMl / 1000) * concentrationMlPerL`
  /// `nutrientGrams ≈ concentrateMl * (pct / 100)`
  ///
  /// Returns `0.0` for non-finite or non-positive inputs.
  static double nutrientGrams(
    double volumeMl,
    double concentrationMlPerL,
    double pct,
  ) {
    if (!volumeMl.isFinite ||
        !concentrationMlPerL.isFinite ||
        !pct.isFinite ||
        volumeMl <= 0 ||
        concentrationMlPerL <= 0 ||
        pct <= 0) {
      return 0.0;
    }
    final clampedPct = pct.clamp(0.0, 100.0);
    return concentrateMl(volumeMl, concentrationMlPerL) * (clampedPct / 100.0);
  }

  /// Returns estimated N, P, and K grams delivered by a single [log].
  static NutrientTotals totalNutrients(FertilizerLogRecord log) {
    return NutrientTotals(
      nitrogenG: nutrientGrams(
        log.volumeMl,
        log.concentrationMlPerL,
        log.nitrogenPct ?? 0,
      ),
      phosphorusG: nutrientGrams(
        log.volumeMl,
        log.concentrationMlPerL,
        log.phosphorusPct ?? 0,
      ),
      potassiumG: nutrientGrams(
        log.volumeMl,
        log.concentrationMlPerL,
        log.potassiumPct ?? 0,
      ),
    );
  }

  /// Sums estimated N, P, and K grams across [logs].
  static NutrientTotals sumNutrients(List<FertilizerLogRecord> logs) {
    var total = NutrientTotals.zero;
    for (final log in logs) {
      total = total + totalNutrients(log);
    }
    return total;
  }

  /// Returns logs sorted newest-first (tie-breaking by [FertilizerLogRecord.id]).
  static List<FertilizerLogRecord> sortNewestFirst(
    List<FertilizerLogRecord> logs,
  ) {
    final sorted = logs.toList()
      ..sort((a, b) {
        final cmp = b.appliedAt.compareTo(a.appliedAt);
        if (cmp != 0) return cmp;
        return b.id.compareTo(a.id);
      });
    return sorted;
  }

  /// Returns logs sorted oldest-first (tie-breaking by [FertilizerLogRecord.id]).
  static List<FertilizerLogRecord> sortChronological(
    List<FertilizerLogRecord> logs,
  ) {
    final sorted = logs.toList()
      ..sort((a, b) {
        final cmp = a.appliedAt.compareTo(b.appliedAt);
        if (cmp != 0) return cmp;
        return a.id.compareTo(b.id);
      });
    return sorted;
  }

  /// Whole calendar days since [plantId] was last fertilized, clamped at `0`.
  ///
  /// Returns `null` when no fertilizer logs exist for [plantId].
  static int? daysSinceLastFeed(
    List<FertilizerLogRecord> logs,
    int plantId,
    DateTime now,
  ) {
    FertilizerLogRecord? latest;
    for (final log in logs) {
      if (log.plantId != plantId) continue;
      if (latest == null ||
          log.appliedAt.isAfter(latest.appliedAt) ||
          (log.appliedAt.isAtSameMomentAs(latest.appliedAt) &&
              log.id > latest.id)) {
        latest = log;
      }
    }
    if (latest == null) return null;
    return math.max(0, LeafDateUtils.daysBetween(latest.appliedAt, now));
  }

  /// Returns `true` when [plantId] has at least one recorded feeding and more
  /// than [intervalDays] whole calendar days have elapsed since the last feed.
  ///
  /// Returns `false` if [intervalDays] is less than `1` or if no logs exist
  /// yet for [plantId] (unknown history is not treated as overdue).
  static bool isOverdueToFeed(
    List<FertilizerLogRecord> logs,
    int plantId, {
    required int intervalDays,
    required DateTime now,
  }) {
    if (intervalDays < 1) return false;
    final days = daysSinceLastFeed(logs, plantId, now);
    if (days == null) return false;
    return days > intervalDays;
  }

  /// Mean calendar days between consecutive fertilizer logs.
  ///
  /// Filters to [plantId] when supplied. Returns `null` when fewer than two
  /// logs are available.
  static double? averageIntervalDays(
    List<FertilizerLogRecord> logs, {
    int? plantId,
  }) {
    final scoped = plantId == null
        ? logs
        : logs.where((l) => l.plantId == plantId).toList();
    if (scoped.length < 2) return null;

    final sorted = sortChronological(scoped);
    var totalDays = 0;
    var gaps = 0;
    for (var i = 1; i < sorted.length; i++) {
      final diff = LeafDateUtils.daysBetween(
        sorted[i - 1].appliedAt,
        sorted[i].appliedAt,
      );
      totalDays += math.max(0, diff);
      gaps++;
    }
    if (gaps == 0) return null;
    return totalDays / gaps;
  }

  /// Groups fertilizer logs by calendar month (oldest month first).
  static List<MonthlyFertilizerTotal> monthlyTotals(
    List<FertilizerLogRecord> logs, {
    int? plantId,
  }) {
    final scoped = plantId == null
        ? logs
        : logs.where((l) => l.plantId == plantId).toList();
    if (scoped.isEmpty) return const [];

    final buckets = <DateTime, _MonthAccumulator>{};
    for (final log in scoped) {
      final key = DateTime(log.appliedAt.year, log.appliedAt.month);
      final acc = buckets.putIfAbsent(key, _MonthAccumulator.new);
      acc.count += 1;
      acc.totalVolumeMl += log.volumeMl.isFinite && log.volumeMl > 0
          ? log.volumeMl
          : 0.0;
      acc.totalConcentrateMl +=
          concentrateMl(log.volumeMl, log.concentrationMlPerL);
      acc.nutrients = acc.nutrients + totalNutrients(log);
    }

    final months = buckets.keys.toList()..sort((a, b) => a.compareTo(b));
    return [
      for (final month in months)
        MonthlyFertilizerTotal(
          month: month,
          count: buckets[month]!.count,
          totalVolumeMl: buckets[month]!.totalVolumeMl,
          totalConcentrateMl: buckets[month]!.totalConcentrateMl,
          nutrients: buckets[month]!.nutrients,
        ),
    ];
  }

  /// Validates mix/log inputs and returns field keys mapped to error messages.
  ///
  /// An empty map means all supplied values are valid.
  static Map<String, String> validateMix({
    String? productName,
    double? concentrationMlPerL,
    double? volumeMl,
    double? waterLiters,
    double? nitrogenPct,
    double? phosphorusPct,
    double? potassiumPct,
    bool requireProductName = true,
  }) {
    final errors = <String, String>{};

    if (requireProductName) {
      final trimmed = productName?.trim() ?? '';
      if (trimmed.isEmpty) {
        errors['productName'] = 'Enter a fertilizer product name.';
      } else if (trimmed.length > 80) {
        errors['productName'] = 'Product name must be 80 characters or fewer.';
      }
    } else if (productName != null && productName.trim().length > 80) {
      errors['productName'] = 'Product name must be 80 characters or fewer.';
    }

    if (concentrationMlPerL == null ||
        !concentrationMlPerL.isFinite ||
        concentrationMlPerL <= 0) {
      errors['concentrationMlPerL'] =
          'Enter a concentration greater than 0 mL/L.';
    } else if (concentrationMlPerL > maxConcentrationMlPerL) {
      errors['concentrationMlPerL'] =
          'Concentration must be $maxConcentrationMlPerL mL/L or less.';
    }

    if (volumeMl != null) {
      if (!volumeMl.isFinite || volumeMl <= 0) {
        errors['volumeMl'] = 'Enter a volume greater than 0 mL.';
      } else if (volumeMl > maxVolumeMl) {
        errors['volumeMl'] = 'Volume must be $maxVolumeMl mL or less.';
      }
    }

    if (waterLiters != null) {
      if (!waterLiters.isFinite || waterLiters <= 0) {
        errors['waterLiters'] = 'Enter a water volume greater than 0 L.';
      } else if (waterLiters > maxWaterLiters) {
        errors['waterLiters'] = 'Water volume must be $maxWaterLiters L or less.';
      }
    }

    void checkPct(String key, String label, double? value) {
      if (value == null) return;
      if (!value.isFinite || value < 0 || value > 100) {
        errors[key] = '$label must be between 0 and 100%.';
      }
    }

    checkPct('nitrogenPct', 'Nitrogen (N)', nitrogenPct);
    checkPct('phosphorusPct', 'Phosphorus (P)', phosphorusPct);
    checkPct('potassiumPct', 'Potassium (K)', potassiumPct);

    return errors;
  }

  /// Simple seasonal strength guide for a calendar [month] (1–12).
  ///
  /// Shifts by 6 months when [hemisphere] is `'southern'`. Out-of-range month
  /// integers are clamped to `1..12`.
  ///
  /// Northern-hemisphere mapping:
  /// - Apr–Jul (peak growing season): [FertilizerStrength.full]
  /// - Mar, Aug–Oct (spring ramp-up & autumn taper): [FertilizerStrength.half]
  /// - Nov–Feb (cool rest / dormancy): [FertilizerStrength.quarter]
  static FertilizerStrength recommendedStrength(
    int month, {
    String hemisphere = 'northern',
  }) {
    final clamped = month.clamp(1, 12);
    final isSouthern = hemisphere.trim().toLowerCase() == 'southern';
    final effectiveMonth =
        isSouthern ? ((clamped - 1 + 6) % 12) + 1 : clamped;

    if (effectiveMonth >= 4 && effectiveMonth <= 7) {
      return FertilizerStrength.full;
    }
    if (effectiveMonth == 3 || (effectiveMonth >= 8 && effectiveMonth <= 10)) {
      return FertilizerStrength.half;
    }
    return FertilizerStrength.quarter;
  }
}

class _MonthAccumulator {
  int count = 0;
  double totalVolumeMl = 0;
  double totalConcentrateMl = 0;
  NutrientTotals nutrients = NutrientTotals.zero;
}
