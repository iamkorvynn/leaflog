/// Calendar-day utilities immune to time-of-day drift.
abstract final class LeafDateUtils {
  /// Returns midnight (00:00:00) of [dt] in the same calendar zone.
  static DateTime startOfDay(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  /// Adds whole calendar days using the local calendar constructor to avoid DST
  /// hour-shift bugs.
  static DateTime addDays(DateTime dt, int days) =>
      DateTime(dt.year, dt.month, dt.day + days);

  /// Signed calendar-day difference: `b - a`. Positive when [b] is after [a].
  static int daysBetween(DateTime a, DateTime b) {
    final utcA = DateTime.utc(a.year, a.month, a.day);
    final utcB = DateTime.utc(b.year, b.month, b.day);
    return utcB.difference(utcA).inDays;
  }

  /// True if [a] and [b] fall on the same local calendar day.
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Returns the Monday (start of ISO week) for [dt].
  static DateTime isoWeekStart(DateTime dt) {
    final day = startOfDay(dt);
    return addDays(day, -(day.weekday - DateTime.monday));
  }

  /// Greeting suited to the hour of day (0..23).
  static String greetingForHour(int hour) {
    final normalized = hour.clamp(0, 23);
    if (normalized < 5) return 'Quiet night';
    if (normalized < 12) return 'Good morning';
    if (normalized < 17) return 'Good afternoon';
    if (normalized < 21) return 'Good evening';
    return 'Good night';
  }

  /// Compact weekday label (Mon..Sun).
  static String shortWeekday(DateTime dt) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[dt.weekday - 1];
  }

  /// Single-letter weekday label (M..S).
  static String initialWeekday(DateTime dt) {
    const names = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return names[dt.weekday - 1];
  }

  /// Short month name (Jan..Dec).
  static String shortMonth(int month) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return names[(month - 1).clamp(0, 11)];
  }

  /// Formats a date like `24 Dec` or `24 Dec 2026` when year differs.
  static String formatShortDate(DateTime dt, {DateTime? now}) {
    final reference = now ?? DateTime.now();
    final base = '${dt.day} ${shortMonth(dt.month)}';
    if (dt.year == reference.year) return base;
    return '$base ${dt.year}';
  }

  /// Human-friendly relative label for due dates.
  static String relativeDueLabel(DateTime dueDate, {required DateTime now}) {
    final diff = daysBetween(now, dueDate);
    if (diff < -1) return '${-diff} days overdue';
    if (diff == -1) return '1 day overdue';
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff < 7) return 'In $diff days';
    if (diff == 7) return 'In 1 week';
    if (diff < 30) {
      final weeks = (diff / 7).round();
      return weeks == 1 ? 'In 1 week' : 'In $weeks weeks';
    }
    return formatShortDate(dueDate, now: now);
  }

  /// Human-friendly relative label for past log entries.
  static String relativePastLabel(DateTime when, {required DateTime now}) {
    final diff = daysBetween(when, now);
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    if (diff > 1 && diff < 7) return '$diff days ago';
    if (diff < 0) return formatShortDate(when, now: now);
    return formatShortDate(when, now: now);
  }

  /// Formats 24h hour/minute as `HH:mm`.
  static String formatTime24(int hour, int minute) {
    final h = hour.clamp(0, 23).toString().padLeft(2, '0');
    final m = minute.clamp(0, 59).toString().padLeft(2, '0');
    return '$h:$m';
  }
}
