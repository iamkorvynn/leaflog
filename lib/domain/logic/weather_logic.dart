import 'dart:math' as math;

import '../models/plant_records.dart';
import '../models/weather_records.dart';
import 'date_utils.dart';
import 'schedule_calculator.dart';

/// Calculated watering interval shift based on recent manual weather entries.
class WateringAdjustment {
  const WateringAdjustment({
    required this.days,
    required this.reasons,
    required this.isStale,
  });

  /// Suggested shift in whole days, clamped to `-2..+3`.
  ///
  /// Positive values suggest delaying watering; negative values suggest
  /// checking soil moisture sooner than scheduled.
  final int days;

  /// Human-readable explanations for each rule that contributed to [days].
  final List<String> reasons;

  /// True when no entries exist or the newest entry is at least 3 days old.
  final bool isStale;
}

/// Weather-adjusted watering forecast for a specific plant schedule.
class WateringForecast {
  const WateringForecast({
    required this.plant,
    required this.schedule,
    required this.baseDueDate,
    required this.adjustedDueDate,
    required this.adjustmentDays,
    required this.explanation,
    required this.isStale,
  });

  final PlantRecord plant;
  final CareScheduleRecord schedule;
  final DateTime baseDueDate;
  final DateTime adjustedDueDate;
  final int adjustmentDays;
  final String explanation;
  final bool isStale;
}

/// Aggregated overview of logged weather over a rolling window (default 7 days).
class WeatherSummary {
  const WeatherSummary({
    required this.entryCount,
    this.avgTempC,
    this.avgHumidityPct,
    required this.totalRainfallMm,
    this.dominantCondition,
    this.latestEntry,
    required this.isStale,
    this.daysSinceLastEntry,
  });

  final int entryCount;
  final double? avgTempC;
  final double? avgHumidityPct;
  final double totalRainfallMm;
  final WeatherCondition? dominantCondition;
  final WeatherEntryRecord? latestEntry;
  final bool isStale;
  final int? daysSinceLastEntry;
}

/// Pure calculators for weather summaries, staleness, and watering adjustments.
///
/// Adjustment rules (computed over non-future entries in the recent window):
/// - Rainfall (last 2 calendar days, `0 <= diff <= 2`):
///   - Total `rainfallMm >= 5.0` → `+2` days (heavy rain delays watering).
///   - Else any [WeatherCondition.rainy] entry → `+1` day.
/// - Humidity (most recent entry in last 3 days with `humidityPct != null`,
///   or latest condition if omitted):
///   - `humidityPct >= 75` → `+1` day.
///   - `humidityPct <= 30` → `-1` day.
///   - No `humidityPct` and latest condition is [WeatherCondition.humid] → `+1`.
/// - Temperature (most recent entry in last 3 days with `tempC != null`,
///   or latest condition if omitted):
///   - `tempC >= 30.0` → `-1` day.
///   - `tempC <= 10.0` → `+1` day.
///   - No `tempC` and latest condition is [WeatherCondition.cold] → `+1`.
/// - Combined conditions across the last 3 days:
///   - Both [WeatherCondition.dry] and [WeatherCondition.hot] present → `-1` day.
///   - [WeatherCondition.windy] present (when heavy rain did not trigger) → `-1` day.
/// - Final result is clamped to `[-2, +3]`.
/// - If no entries exist or the latest entry is at least 3 days old
///   ([isStale] is `true`), returns `0` days with an explanatory message.
abstract final class WeatherLogic {
  static const int minAdjustmentDays = -2;
  static const int maxAdjustmentDays = 3;
  static const int defaultStaleAfterDays = 3;
  static const int defaultSummaryWindowDays = 7;

  /// Returns entries sorted newest-first (tie-breaking by [WeatherEntryRecord.id]).
  static List<WeatherEntryRecord> sortNewestFirst(
    List<WeatherEntryRecord> entries,
  ) {
    final sorted = entries.toList()
      ..sort((a, b) {
        final cmp = b.recordedAt.compareTo(a.recordedAt);
        if (cmp != 0) return cmp;
        return b.id.compareTo(a.id);
      });
    return sorted;
  }

  /// Filters out future-dated entries relative to calendar day [now].
  static List<WeatherEntryRecord> _nonFuture(
    List<WeatherEntryRecord> entries,
    DateTime now,
  ) {
    return entries
        .where((e) => LeafDateUtils.daysBetween(e.recordedAt, now) >= 0)
        .toList();
  }

  /// Whole calendar days elapsed since the latest non-future entry, or `null`.
  static int? daysSinceLastEntry(
    List<WeatherEntryRecord> entries, {
    required DateTime now,
  }) {
    final past = sortNewestFirst(_nonFuture(entries, now));
    if (past.isEmpty) return null;
    return math.max(0, LeafDateUtils.daysBetween(past.first.recordedAt, now));
  }

  /// Returns `true` when there is no non-future weather entry in the last
  /// [staleAfterDays] calendar days (default 3: diff `>= 3` is stale).
  static bool isStale(
    List<WeatherEntryRecord> entries, {
    required DateTime now,
    int staleAfterDays = defaultStaleAfterDays,
  }) {
    final days = daysSinceLastEntry(entries, now: now);
    if (days == null) return true;
    return days >= staleAfterDays;
  }

  /// Computes a clamped watering adjustment (`-2..+3` days) with reason labels.
  static WateringAdjustment wateringAdjustment(
    List<WeatherEntryRecord> entries, {
    required DateTime now,
  }) {
    final past = sortNewestFirst(_nonFuture(entries, now));
    if (past.isEmpty) {
      return const WateringAdjustment(
        days: 0,
        reasons: ['No weather observations logged yet.'],
        isStale: true,
      );
    }

    if (isStale(past, now: now)) {
      final age = daysSinceLastEntry(past, now: now) ?? defaultStaleAfterDays;
      return WateringAdjustment(
        days: 0,
        reasons: [
          'Latest weather entry is $age days old — log fresh conditions for an adjustment.',
        ],
        isStale: true,
      );
    }

    // Recent window matches fresh window: 0, 1, or 2 days ago (< 3).
    final recent = past
        .where((e) => LeafDateUtils.daysBetween(e.recordedAt, now) < defaultStaleAfterDays)
        .toList();
    // Rain window covers last 2 calendar days ago (0, 1, or 2 days ago).
    final rainWindow = past
        .where((e) => LeafDateUtils.daysBetween(e.recordedAt, now) <= 2)
        .toList();

    var rawDays = 0;
    final reasons = <String>[];

    // 1. Rainfall rule (summed across last 2 days).
    var totalRainMm = 0.0;
    var hasRainyCondition = false;
    for (final entry in rainWindow) {
      final rain = entry.rainfallMm;
      if (rain != null && rain > 0) {
        totalRainMm += rain;
      }
      if (entry.condition == WeatherCondition.rainy) {
        hasRainyCondition = true;
      }
    }

    final heavyRain = totalRainMm >= 5.0;
    if (heavyRain) {
      rawDays += 2;
      reasons.add(
        'Heavy rain (${_formatCompact(totalRainMm)} mm in last 2 days): +2d',
      );
    } else if (hasRainyCondition) {
      rawDays += 1;
      reasons.add('Recent rainy conditions slow soil drying: +1d');
    }

    // 2. Humidity rule (most recent entry with humidityPct, else condition).
    final latestHumidityEntry = _firstWhereOrNull(
      recent,
      (e) => e.humidityPct != null,
    );
    if (latestHumidityEntry != null) {
      final humidity = latestHumidityEntry.humidityPct!;
      if (humidity >= 75) {
        rawDays += 1;
        reasons.add('High humidity ($humidity%): +1d');
      } else if (humidity <= 30) {
        rawDays -= 1;
        reasons.add('Very low humidity ($humidity%): -1d');
      }
    } else if (recent.first.condition == WeatherCondition.humid) {
      rawDays += 1;
      reasons.add('Humid conditions slow evaporation: +1d');
    }

    // 3. Temperature rule (most recent entry with tempC, else condition).
    final latestTempEntry = _firstWhereOrNull(
      recent,
      (e) => e.tempC != null,
    );
    if (latestTempEntry != null) {
      final temp = latestTempEntry.tempC!;
      if (temp >= 30.0) {
        rawDays -= 1;
        reasons.add('Warm temperature (${_formatCompact(temp)}°C): -1d');
      } else if (temp <= 10.0) {
        rawDays += 1;
        reasons.add('Cool temperature (${_formatCompact(temp)}°C): +1d');
      }
    } else if (recent.first.condition == WeatherCondition.cold) {
      rawDays += 1;
      reasons.add('Cold conditions slow evaporation: +1d');
    }

    // 4. Combined condition rules across the recent window.
    final conditions = recent.map((e) => e.condition).toSet();
    if (conditions.contains(WeatherCondition.dry) &&
        conditions.contains(WeatherCondition.hot)) {
      rawDays -= 1;
      reasons.add('Dry and hot conditions increase drying: -1d');
    }
    if (conditions.contains(WeatherCondition.windy) && !heavyRain) {
      rawDays -= 1;
      reasons.add('Windy conditions speed evaporation: -1d');
    }

    final clamped = rawDays.clamp(minAdjustmentDays, maxAdjustmentDays);
    if (rawDays != clamped) {
      reasons.add(
        'Clamped to ${clamped >= 0 ? '+$clamped' : '$clamped'}d limit.',
      );
    }

    if (reasons.isEmpty) {
      reasons.add('Mild recent conditions — keep your regular schedule.');
    }

    return WateringAdjustment(
      days: clamped,
      reasons: reasons,
      isStale: false,
    );
  }

  /// Convenience helper returning just the clamped adjustment day shift.
  static int wateringAdjustmentDays(
    List<WeatherEntryRecord> entries, {
    required DateTime now,
  }) =>
      wateringAdjustment(entries, now: now).days;

  /// Projects a plant's adjusted watering due date using [wateringAdjustment].
  static WateringForecast forecastForPlant(
    PlantRecord plant,
    CareScheduleRecord schedule,
    List<WeatherEntryRecord> entries, {
    required DateTime now,
  }) {
    final adjustment = wateringAdjustment(entries, now: now);
    final baseDue = ScheduleCalculator.effectiveDueDate(schedule);
    final adjustedDue = LeafDateUtils.addDays(baseDue, adjustment.days);
    final formattedBase = LeafDateUtils.formatShortDate(baseDue, now: now);
    final formattedAdjusted =
        LeafDateUtils.formatShortDate(adjustedDue, now: now);

    final String explanation;
    if (adjustment.isStale) {
      explanation =
          '${plant.name} stays due $formattedBase — ${adjustment.reasons.first}';
    } else if (adjustment.days > 0) {
      final unit = adjustment.days == 1 ? 'day' : 'days';
      explanation =
          '${plant.name} shifts from $formattedBase to $formattedAdjusted (+${adjustment.days} $unit).';
    } else if (adjustment.days < 0) {
      final absDays = adjustment.days.abs();
      final unit = absDays == 1 ? 'day' : 'days';
      explanation =
          'Check ${plant.name} sooner: $formattedAdjusted ($absDays $unit earlier than $formattedBase).';
    } else {
      explanation =
          '${plant.name} stays on track for $formattedBase with no shift needed.';
    }

    return WateringForecast(
      plant: plant,
      schedule: schedule,
      baseDueDate: baseDue,
      adjustedDueDate: adjustedDue,
      adjustmentDays: adjustment.days,
      explanation: explanation,
      isStale: adjustment.isStale,
    );
  }

  /// Summarizes average temperature, average humidity, total rainfall, and
  /// dominant condition over the last [windowDays] calendar days (default 7).
  static WeatherSummary summarizeWeather(
    List<WeatherEntryRecord> entries, {
    required DateTime now,
    int windowDays = defaultSummaryWindowDays,
  }) {
    final past = sortNewestFirst(_nonFuture(entries, now));
    final latest = past.isEmpty ? null : past.first;
    final age = latest == null
        ? null
        : math.max(0, LeafDateUtils.daysBetween(latest.recordedAt, now));
    final stale = age == null || age >= defaultStaleAfterDays;

    if (windowDays < 1 || past.isEmpty) {
      return WeatherSummary(
        entryCount: 0,
        totalRainfallMm: 0.0,
        latestEntry: latest,
        isStale: stale,
        daysSinceLastEntry: age,
      );
    }

    final inWindow = past
        .where((e) => LeafDateUtils.daysBetween(e.recordedAt, now) < windowDays)
        .toList();

    if (inWindow.isEmpty) {
      return WeatherSummary(
        entryCount: 0,
        totalRainfallMm: 0.0,
        latestEntry: latest,
        isStale: stale,
        daysSinceLastEntry: age,
      );
    }

    var tempSum = 0.0;
    var tempCount = 0;
    var humiditySum = 0;
    var humidityCount = 0;
    var rainTotal = 0.0;
    final conditionCounts = <WeatherCondition, int>{};

    // inWindow is sorted newest-first so ties naturally favor the newest.
    for (final entry in inWindow) {
      if (entry.tempC != null) {
        tempSum += entry.tempC!;
        tempCount++;
      }
      if (entry.humidityPct != null) {
        humiditySum += entry.humidityPct!;
        humidityCount++;
      }
      if (entry.rainfallMm != null && entry.rainfallMm! > 0) {
        rainTotal += entry.rainfallMm!;
      }
      conditionCounts.update(
        entry.condition,
        (c) => c + 1,
        ifAbsent: () => 1,
      );
    }

    WeatherCondition? dominant;
    var bestCount = 0;
    for (final entry in inWindow) {
      final count = conditionCounts[entry.condition] ?? 0;
      if (count > bestCount) {
        bestCount = count;
        dominant = entry.condition;
      }
    }

    return WeatherSummary(
      entryCount: inWindow.length,
      avgTempC: tempCount == 0 ? null : tempSum / tempCount,
      avgHumidityPct: humidityCount == 0 ? null : humiditySum / humidityCount,
      totalRainfallMm: rainTotal,
      dominantCondition: dominant,
      latestEntry: latest,
      isStale: stale,
      daysSinceLastEntry: age,
    );
  }

  static WeatherEntryRecord? _firstWhereOrNull(
    List<WeatherEntryRecord> items,
    bool Function(WeatherEntryRecord) test,
  ) {
    for (final item in items) {
      if (test(item)) return item;
    }
    return null;
  }

  static String _formatCompact(double value) {
    final fixed = value.toStringAsFixed(1);
    return fixed.endsWith('.0') ? fixed.substring(0, fixed.length - 2) : fixed;
  }
}
