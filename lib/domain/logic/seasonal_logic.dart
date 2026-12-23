import '../models/care_action.dart';
import '../models/plant_records.dart';
import '../models/seasonal_records.dart';
import 'date_utils.dart';
import 'schedule_calculator.dart';

/// Pure seasonal calendar, interval adjustment, and forward task calculations.
abstract final class SeasonalLogic {
  static const List<String> _fullMonthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// Returns the meteorological [Season] for [date] in [hemisphere].
  ///
  /// Northern hemisphere:
  /// - Spring: Mar, Apr, May
  /// - Summer: Jun, Jul, Aug
  /// - Autumn: Sep, Oct, Nov
  /// - Winter: Dec, Jan, Feb
  ///
  /// Southern hemisphere shifts each season by 6 months.
  static Season seasonForDate(DateTime date, Hemisphere hemisphere) {
    final month = date.month;
    final northern = switch (month) {
      3 || 4 || 5 => Season.spring,
      6 || 7 || 8 => Season.summer,
      9 || 10 || 11 => Season.autumn,
      _ => Season.winter,
    };
    if (hemisphere == Hemisphere.northern) return northern;
    return switch (northern) {
      Season.spring => Season.autumn,
      Season.summer => Season.winter,
      Season.autumn => Season.spring,
      Season.winter => Season.summer,
    };
  }

  /// Ordered calendar month numbers (1..12) belonging to [season] in [hemisphere].
  static List<int> seasonMonths(Season season, Hemisphere hemisphere) {
    final northernMonths = switch (season) {
      Season.spring => const [3, 4, 5],
      Season.summer => const [6, 7, 8],
      Season.autumn => const [9, 10, 11],
      Season.winter => const [12, 1, 2],
    };
    if (hemisphere == Hemisphere.northern) return northernMonths;
    return switch (season) {
      Season.spring => const [9, 10, 11],
      Season.summer => const [12, 1, 2],
      Season.autumn => const [3, 4, 5],
      Season.winter => const [6, 7, 8],
    };
  }

  /// Concise month span label such as `Dec – Feb`.
  static String seasonMonthsLabel(Season season, Hemisphere hemisphere) {
    final months = seasonMonths(season, hemisphere);
    return '${LeafDateUtils.shortMonth(months.first)} – ${LeafDateUtils.shortMonth(months.last)}';
  }

  /// Formats a month anchor date as `December 2026`.
  static String monthYearLabel(DateTime date) {
    final name = _fullMonthNames[(date.month - 1).clamp(0, 11)];
    return '$name ${date.year}';
  }

  /// Returns the interval pacing multiplier for [action] during [season].
  ///
  /// Values > 1.0 stretch the interval (less frequent care); values < 1.0
  /// tighten it (more frequent care):
  /// - **Water**: spring `1.0`, summer `0.85` (faster evaporation), autumn `1.15`,
  ///   winter `1.4` (slower growth & evaporation).
  /// - **Fertilize**: spring `0.9` (active growth), summer `1.0`, autumn `1.35`,
  ///   winter `2.0` (dormancy pause / half frequency).
  /// - **Mist**: spring `1.0`, summer `0.85` (warm dry air), autumn `1.0`,
  ///   winter `0.9` (dry indoor heating).
  /// - **Prune**: spring `0.9`, summer `1.0`, autumn `1.15`, winter `1.5`.
  /// - **Repot**: spring `1.0`, summer `1.0`, autumn `1.25`, winter `1.5`.
  static double intervalMultiplier(Season season, CareActionType action) {
    return switch (action) {
      CareActionType.water => switch (season) {
        Season.spring => 1.0,
        Season.summer => 0.85,
        Season.autumn => 1.15,
        Season.winter => 1.4,
      },
      CareActionType.fertilize => switch (season) {
        Season.spring => 0.9,
        Season.summer => 1.0,
        Season.autumn => 1.35,
        Season.winter => 2.0,
      },
      CareActionType.mist => switch (season) {
        Season.spring => 1.0,
        Season.summer => 0.85,
        Season.autumn => 1.0,
        Season.winter => 0.9,
      },
      CareActionType.prune => switch (season) {
        Season.spring => 0.9,
        Season.summer => 1.0,
        Season.autumn => 1.15,
        Season.winter => 1.5,
      },
      CareActionType.repot => switch (season) {
        Season.spring => 1.0,
        Season.summer => 1.0,
        Season.autumn => 1.25,
        Season.winter => 1.5,
      },
    };
  }

  /// Applies [intervalMultiplier] to [baseIntervalDays], rounding to whole days
  /// with a minimum of 1 day.
  static int adjustedIntervalDays(
    int baseIntervalDays,
    Season season,
    CareActionType action,
  ) {
    final safeBase = baseIntervalDays < 1 ? 1 : baseIntervalDays;
    final adjusted = (safeBase * intervalMultiplier(season, action)).round();
    return adjusted < 1 ? 1 : adjusted;
  }

  /// First calendar day of the current meteorological season containing [date].
  static DateTime seasonStart(DateTime date, Hemisphere hemisphere) {
    final season = seasonForDate(date, hemisphere);
    final months = seasonMonths(season, hemisphere);
    final firstMonth = months.first;
    final year = (firstMonth == 12 && date.month <= 2)
        ? date.year - 1
        : date.year;
    return DateTime(year, firstMonth, 1);
  }

  /// First calendar day of the next meteorological season strictly after [date].
  static DateTime nextSeasonStart(DateTime date, Hemisphere hemisphere) {
    final day = LeafDateUtils.startOfDay(date);
    final season = seasonForDate(day, hemisphere);
    final months = seasonMonths(season, hemisphere);
    final lastMonth = months.last;
    if (lastMonth == 12) {
      return DateTime(day.year + 1, 1, 1);
    }
    if (lastMonth == 2) {
      final year = day.month == 12 ? day.year + 1 : day.year;
      return DateTime(year, 3, 1);
    }
    return DateTime(day.year, lastMonth + 1, 1);
  }

  /// Whole calendar days remaining until [nextSeasonStart].
  static int daysUntilNextSeason(DateTime date, Hemisphere hemisphere) {
    final today = LeafDateUtils.startOfDay(date);
    final nextStart = nextSeasonStart(today, hemisphere);
    return LeafDateUtils.daysBetween(today, nextStart);
  }

  /// Elapsed fraction of the current season in `0.0..1.0`.
  ///
  /// Returns `0.0` on the season's opening day and approaches `1.0` on its
  /// final day. Accounts for leap years via exact calendar math.
  static double seasonProgress(DateTime date, Hemisphere hemisphere) {
    final today = LeafDateUtils.startOfDay(date);
    final start = seasonStart(today, hemisphere);
    final end = nextSeasonStart(today, hemisphere);
    final totalDays = LeafDateUtils.daysBetween(start, end);
    if (totalDays <= 0) return 0.0;
    final elapsedDays = LeafDateUtils.daysBetween(start, today);
    return (elapsedDays / totalDays).clamp(0.0, 1.0);
  }

  /// Returns active, enabled care tasks whose effective due date falls within
  /// `[startOfDay(now), startOfDay(now) + daysAhead]`, sorted chronologically
  /// by due date, action sort order, and plant name.
  ///
  /// Archived plants, disabled schedules, past overdue dates, and negative
  /// [daysAhead] values are excluded.
  static List<SeasonalTask> upcomingSeasonalTasks(
    List<PlantRecord> plants,
    List<CareScheduleRecord> schedules, {
    required DateTime now,
    Hemisphere hemisphere = Hemisphere.northern,
    int daysAhead = 60,
  }) {
    if (daysAhead < 0) return const [];

    final today = LeafDateUtils.startOfDay(now);
    final plantById = {
      for (final p in plants)
        if (!p.isArchived) p.id: p,
    };

    final tasks = <SeasonalTask>[];
    for (final schedule in schedules) {
      if (!schedule.isEnabled) continue;
      final plant = plantById[schedule.plantId];
      if (plant == null) continue;

      final due = ScheduleCalculator.effectiveDueDate(schedule);
      final deltaDays = LeafDateUtils.daysBetween(today, due);
      if (deltaDays < 0 || deltaDays > daysAhead) continue;

      tasks.add(
        SeasonalTask(
          plantId: plant.id,
          plantName: plant.name,
          action: schedule.actionType,
          dueDate: due,
          season: seasonForDate(due, hemisphere),
        ),
      );
    }

    tasks.sort((a, b) {
      final dueCmp = a.dueDate.compareTo(b.dueDate);
      if (dueCmp != 0) return dueCmp;
      final actionCmp = a.action.sortOrder.compareTo(b.action.sortOrder);
      if (actionCmp != 0) return actionCmp;
      return a.plantName.toLowerCase().compareTo(b.plantName.toLowerCase());
    });
    return tasks;
  }

  /// Groups [tasks] by calendar month (`DateTime(year, month)`), preserving
  /// chronological order of months and sorting tasks inside each month.
  static Map<DateTime, List<SeasonalTask>> tasksByMonth(
    List<SeasonalTask> tasks,
  ) {
    final sorted = List<SeasonalTask>.from(tasks)
      ..sort((a, b) {
        final dueCmp = a.dueDate.compareTo(b.dueDate);
        if (dueCmp != 0) return dueCmp;
        final actionCmp = a.action.sortOrder.compareTo(b.action.sortOrder);
        if (actionCmp != 0) return actionCmp;
        return a.plantName.toLowerCase().compareTo(b.plantName.toLowerCase());
      });

    final grouped = <DateTime, List<SeasonalTask>>{};
    for (final task in sorted) {
      final key = DateTime(task.dueDate.year, task.dueDate.month);
      grouped.putIfAbsent(key, () => <SeasonalTask>[]).add(task);
    }
    return grouped;
  }
}
