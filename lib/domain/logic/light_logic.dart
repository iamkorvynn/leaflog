import 'dart:math' as math;

import '../models/light_level.dart';
import '../models/light_records.dart';
import '../models/plant_records.dart';
import 'date_utils.dart';

/// Recommended daily light duration window (in hours) for a [LightLevel].
class LightHoursRange {
  const LightHoursRange({
    required this.minHours,
    required this.maxHours,
  });

  final double minHours;
  final double maxHours;

  /// Midpoint of the recommended range.
  double get midpoint => (minHours + maxHours) / 2.0;

  /// Inclusive check for whether [hours] falls inside this range.
  bool contains(double hours) => hours >= minHours && hours <= maxHours;

  /// Compact display string such as `6–8 h`.
  String get label {
    String fmt(double v) =>
        (v - v.roundToDouble()).abs() < 0.01 ? v.round().toString() : v.toStringAsFixed(1);
    return '${fmt(minHours)}–${fmt(maxHours)} h';
  }
}

/// Counts and derived metrics summarizing light adequacy for a plant.
class LightAdequacySummary {
  const LightAdequacySummary({
    required this.totalCount,
    required this.tooLowCount,
    required this.adequateCount,
    required this.tooHighCount,
    required this.unknownCount,
    required this.percentAdequate,
    required this.dominantAdequacy,
    this.averageHours,
    required this.streakDays,
  });

  static const empty = LightAdequacySummary(
    totalCount: 0,
    tooLowCount: 0,
    adequateCount: 0,
    tooHighCount: 0,
    unknownCount: 0,
    percentAdequate: 0,
    dominantAdequacy: LightAdequacy.unknown,
    streakDays: 0,
  );

  final int totalCount;
  final int tooLowCount;
  final int adequateCount;
  final int tooHighCount;
  final int unknownCount;

  /// Share of logs that fell within the plant's target range (`0..100`).
  final double percentAdequate;

  /// Most frequent adequacy classification across evaluated logs.
  final LightAdequacy dominantAdequacy;

  /// Mean daily light hours across logged days, or `null` if no valid logs.
  final double? averageHours;

  /// Consecutive adequate days ending today or yesterday.
  final int streakDays;
}

/// Weekly bucket of logged light exposure hours.
class WeeklyLightBucket {
  const WeeklyLightBucket({
    required this.weekStart,
    required this.label,
    required this.totalHours,
    required this.averageDailyHours,
    required this.entryCount,
  });

  /// Monday (ISO week start) representing this bucket.
  final DateTime weekStart;

  /// Short label such as `14 Dec`.
  final String label;

  /// Sum of valid logged light hours during this ISO week.
  final double totalHours;

  /// Mean daily exposure across distinct logged days in this week (`0` if empty).
  final double averageDailyHours;

  /// Number of log entries recorded in this ISO week.
  final int entryCount;
}

/// Pure calculators, summaries, and validators for light exposure analysis.
///
/// Documented target daily light hour bands by [LightLevel]:
/// - [LightLevel.low]: `2–4 h` (shaded room or north-facing window)
/// - [LightLevel.medium]: `4–6 h` (soft daylight near an east/filtered window)
/// - [LightLevel.brightIndirect]: `6–8 h` (bright room shielded from harsh sun)
/// - [LightLevel.direct]: `6–10 h` (several hours of direct sunbeams daily)
///
/// Documented indoor illuminance bands (`luxCategory`):
/// - `< 500 lx`: Very low
/// - `500–999 lx`: Low
/// - `1,000–2,499 lx`: Medium
/// - `2,500–9,999 lx`: Bright indirect
/// - `10,000–24,999 lx`: Very bright
/// - `≥ 25,000 lx`: Direct sun
abstract final class LightLogic {
  static const double minHoursInput = 0.0;
  static const double maxHoursInput = 16.0;
  static const int maxLuxInput = 200000;
  static const int maxLocationLength = 80;
  static const int maxNoteLength = 300;

  /// Returns the target daily light exposure range for [level].
  static LightHoursRange targetHoursRange(LightLevel level) {
    switch (level) {
      case LightLevel.low:
        return const LightHoursRange(minHours: 2, maxHours: 4);
      case LightLevel.medium:
        return const LightHoursRange(minHours: 4, maxHours: 6);
      case LightLevel.brightIndirect:
        return const LightHoursRange(minHours: 6, maxHours: 8);
      case LightLevel.direct:
        return const LightHoursRange(minHours: 6, maxHours: 10);
    }
  }

  /// Evaluates [hours] of daily light against the target range for [level].
  static LightAdequacy adequacyFor(double hours, LightLevel level) {
    if (!hours.isFinite || hours < 0) return LightAdequacy.unknown;
    final range = targetHoursRange(level);
    if (hours < range.minHours) return LightAdequacy.tooLow;
    if (hours > range.maxHours) return LightAdequacy.tooHigh;
    return LightAdequacy.adequate;
  }

  /// Returns logs sorted newest-first (tie-breaking by [LightLogRecord.id]).
  static List<LightLogRecord> sortNewestFirst(List<LightLogRecord> logs) {
    final sorted = logs.toList()
      ..sort((a, b) {
        final cmp = b.recordedAt.compareTo(a.recordedAt);
        if (cmp != 0) return cmp;
        return b.id.compareTo(a.id);
      });
    return sorted;
  }

  static bool _isValidHours(double hours) => hours.isFinite && hours >= 0;

  /// Aggregates valid logs into total hours per local calendar day.
  static Map<DateTime, double> _dailyTotals(List<LightLogRecord> logs) {
    final byDay = <DateTime, double>{};
    for (final log in logs) {
      if (!_isValidHours(log.hoursOfLight)) continue;
      final day = LeafDateUtils.startOfDay(log.recordedAt);
      byDay[day] = (byDay[day] ?? 0.0) + log.hoursOfLight;
    }
    return byDay;
  }

  /// Computes the average daily light hours over the trailing [days] calendar
  /// days (inclusive of the anchor day).
  ///
  /// Multiple entries recorded on the same day are summed before averaging so
  /// split morning/afternoon sessions represent a single day's total exposure.
  /// Future entries relative to [now] are excluded. When [now] is omitted, the
  /// most recent log date is used as the window anchor.
  static double? averageHours(
    List<LightLogRecord> logs, {
    int days = 7,
    DateTime? now,
  }) {
    if (days <= 0 || logs.isEmpty) return null;

    final validLogs = logs.where((l) => _isValidHours(l.hoursOfLight)).toList();
    if (validLogs.isEmpty) return null;

    final anchor = now != null
        ? LeafDateUtils.startOfDay(now)
        : LeafDateUtils.startOfDay(sortNewestFirst(validLogs).first.recordedAt);

    final dailyTotals = <DateTime, double>{};
    for (final log in validLogs) {
      final diff = LeafDateUtils.daysBetween(log.recordedAt, anchor);
      if (diff < 0 || diff >= days) continue;
      final day = LeafDateUtils.startOfDay(log.recordedAt);
      dailyTotals[day] = (dailyTotals[day] ?? 0.0) + log.hoursOfLight;
    }

    if (dailyTotals.isEmpty) return null;
    final sum = dailyTotals.values.fold<double>(0.0, (acc, v) => acc + v);
    return sum / dailyTotals.length;
  }

  /// Computes counts, adequacy percentage, dominant state, mean daily hours,
  /// and current adequate-day streak for [plant]'s logs.
  static LightAdequacySummary adequacySummary(
    List<LightLogRecord> logs,
    PlantRecord plant, {
    DateTime? now,
  }) {
    final matching = logs.where((l) => l.plantId == plant.id).toList();
    if (matching.isEmpty) return LightAdequacySummary.empty;

    var tooLow = 0;
    var adequate = 0;
    var tooHigh = 0;
    var unknown = 0;

    for (final log in matching) {
      switch (adequacyFor(log.hoursOfLight, plant.lightLevel)) {
        case LightAdequacy.tooLow:
          tooLow++;
        case LightAdequacy.adequate:
          adequate++;
        case LightAdequacy.tooHigh:
          tooHigh++;
        case LightAdequacy.unknown:
          unknown++;
      }
    }

    final total = matching.length;
    final percentAdequate = total == 0 ? 0.0 : (adequate / total) * 100.0;

    final counts = <LightAdequacy, int>{
      LightAdequacy.adequate: adequate,
      LightAdequacy.tooLow: tooLow,
      LightAdequacy.tooHigh: tooHigh,
      LightAdequacy.unknown: unknown,
    };

    var dominant = LightAdequacy.unknown;
    var bestCount = -1;
    for (final entry in counts.entries) {
      if (entry.value > bestCount) {
        bestCount = entry.value;
        dominant = entry.key;
      }
    }

    final daily = _dailyTotals(matching);
    final avgHours = daily.isEmpty
        ? null
        : daily.values.fold<double>(0.0, (acc, v) => acc + v) / daily.length;

    return LightAdequacySummary(
      totalCount: total,
      tooLowCount: tooLow,
      adequateCount: adequate,
      tooHighCount: tooHigh,
      unknownCount: unknown,
      percentAdequate: percentAdequate,
      dominantAdequacy: dominant,
      averageHours: avgHours,
      streakDays: streakOfAdequateDays(
        matching,
        plant.lightLevel,
        now: now,
      ),
    );
  }

  /// Counts consecutive calendar days with adequate total light exposure.
  ///
  /// When [now] is provided, the streak may end on today or yesterday so an
  /// active streak stays intact until the user logs the current day.
  static int streakOfAdequateDays(
    List<LightLogRecord> logs,
    LightLevel level, {
    DateTime? now,
  }) {
    final daily = _dailyTotals(logs);
    if (daily.isEmpty) return 0;

    final adequateDays = <DateTime>{
      for (final entry in daily.entries)
        if (adequacyFor(entry.value, level) == LightAdequacy.adequate)
          entry.key,
    };
    if (adequateDays.isEmpty) return 0;

    DateTime cursor;
    if (now != null) {
      final today = LeafDateUtils.startOfDay(now);
      final yesterday = LeafDateUtils.addDays(today, -1);
      if (adequateDays.contains(today)) {
        cursor = today;
      } else if (adequateDays.contains(yesterday)) {
        cursor = yesterday;
      } else {
        return 0;
      }
    } else {
      final latestLogged = daily.keys.reduce((a, b) => a.isAfter(b) ? a : b);
      if (!adequateDays.contains(latestLogged)) return 0;
      cursor = latestLogged;
    }

    var streak = 0;
    while (adequateDays.contains(cursor)) {
      streak++;
      cursor = LeafDateUtils.addDays(cursor, -1);
    }
    return streak;
  }

  /// Classifies a measured illuminance reading (in lux) into a readable label.
  static String luxCategory(int? lux) {
    if (lux == null || lux < 0) return 'Not measured';
    if (lux < 500) return 'Very low';
    if (lux < 1000) return 'Low';
    if (lux < 2500) return 'Medium';
    if (lux < 10000) return 'Bright indirect';
    if (lux < 25000) return 'Very bright';
    return 'Direct sun';
  }

  /// Returns practical placement advice for [adequacy] given [level].
  static String recommendation(LightAdequacy adequacy, LightLevel level) {
    final range = targetHoursRange(level).label;
    switch (adequacy) {
      case LightAdequacy.tooLow:
        switch (level) {
          case LightLevel.low:
            return 'Move closer to ambient daylight or add a gentle lamp to reach $range daily.';
          case LightLevel.medium:
            return 'Shift closer to an east or filtered window to aim for $range of soft daylight.';
          case LightLevel.brightIndirect:
            return 'Place nearer an unobstructed bright window or sheer curtain to hit $range.';
          case LightLevel.direct:
            return 'Move to a sunnier south- or west-facing spot (or supplement with a grow light) for $range.';
        }
      case LightAdequacy.adequate:
        return 'Right in the $range target window for ${level.label.toLowerCase()} light. Keep this spot steady.';
      case LightAdequacy.tooHigh:
        switch (level) {
          case LightLevel.low:
            return 'Pull back into softer shade to stay within $range and avoid faded foliage.';
          case LightLevel.medium:
            return 'Step a bit farther from the glass or filter midday rays to hold $range.';
          case LightLevel.brightIndirect:
            return 'Diffuse harsh rays with a sheer curtain or shift slightly back to stay near $range.';
          case LightLevel.direct:
            return 'Even sun-loving plants benefit from a brief afternoon break above $range; watch for scorch.';
        }
      case LightAdequacy.unknown:
        return 'Log daily light hours to compare against this plant’s $range target.';
    }
  }

  /// Groups logs into [weeks] chronological ISO-week buckets ending with the
  /// anchor week (derived from [now], or the newest log date when omitted).
  static List<WeeklyLightBucket> weeklyHours(
    List<LightLogRecord> logs, {
    int weeks = 6,
    DateTime? now,
  }) {
    if (weeks <= 0) return const [];

    final validLogs = logs.where((l) => _isValidHours(l.hoursOfLight)).toList();
    final anchorDay = now != null
        ? LeafDateUtils.startOfDay(now)
        : (validLogs.isEmpty
            ? DateTime(2000, 1, 3)
            : LeafDateUtils.startOfDay(
                sortNewestFirst(validLogs).first.recordedAt,
              ));

    final currentWeekStart = LeafDateUtils.isoWeekStart(anchorDay);
    final buckets = <WeeklyLightBucket>[];

    for (var i = weeks - 1; i >= 0; i--) {
      final weekStart = LeafDateUtils.addDays(currentWeekStart, -7 * i);
      final weekEndExclusive = LeafDateUtils.addDays(weekStart, 7);

      var totalHours = 0.0;
      var entryCount = 0;
      final distinctDays = <DateTime>{};

      for (final log in validLogs) {
        final day = LeafDateUtils.startOfDay(log.recordedAt);
        if (!day.isBefore(weekStart) && day.isBefore(weekEndExclusive)) {
          totalHours += log.hoursOfLight;
          entryCount++;
          distinctDays.add(day);
        }
      }

      final avgDaily =
          distinctDays.isEmpty ? 0.0 : totalHours / distinctDays.length;

      buckets.add(
        WeeklyLightBucket(
          weekStart: weekStart,
          label: '${weekStart.day} ${LeafDateUtils.shortMonth(weekStart.month)}',
          totalHours: totalHours,
          averageDailyHours: avgDaily,
          entryCount: entryCount,
        ),
      );
    }

    return buckets;
  }

  /// Validates user-entered light log fields, returning field-keyed errors.
  static Map<String, String> validateLog({
    required double? hoursOfLight,
    int? intensityLux,
    String? location,
    String? note,
  }) {
    final errors = <String, String>{};

    if (hoursOfLight == null || !hoursOfLight.isFinite) {
      errors['hoursOfLight'] = 'Enter hours of light between 0 and 16.';
    } else if (hoursOfLight < minHoursInput || hoursOfLight > maxHoursInput) {
      errors['hoursOfLight'] = 'Hours of light must be between 0 and 16.';
    }

    if (intensityLux != null &&
        (intensityLux < 0 || intensityLux > maxLuxInput)) {
      errors['intensityLux'] =
          'Lux must be between 0 and ${math.max(maxLuxInput, 1)}.';
    }

    if (location != null && location.trim().length > maxLocationLength) {
      errors['location'] =
          'Location must be $maxLocationLength characters or fewer.';
    }

    if (note != null && note.trim().length > maxNoteLength) {
      errors['note'] = 'Note must be $maxNoteLength characters or fewer.';
    }

    return errors;
  }
}
