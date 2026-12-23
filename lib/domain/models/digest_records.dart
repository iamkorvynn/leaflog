/// Quiet-hours window during which reminders should not arrive.
/// Supports overnight windows such as 22:00–07:00.
class QuietHours {
  const QuietHours({
    required this.enabled,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
  });

  final bool enabled;
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;

  int get startMinutes => startHour * 60 + startMinute;
  int get endMinutes => endHour * 60 + endMinute;
  bool get wrapsMidnight => startMinutes > endMinutes;

  bool containsMinutes(int minutesOfDay) {
    if (!enabled) return false;
    if (startMinutes == endMinutes) return true;
    if (wrapsMidnight) {
      return minutesOfDay >= startMinutes || minutesOfDay < endMinutes;
    }
    return minutesOfDay >= startMinutes && minutesOfDay < endMinutes;
  }

  bool contains(DateTime time) =>
      containsMinutes(time.hour * 60 + time.minute);
}

/// One line of the reminder digest.
class DigestItem {
  const DigestItem({
    required this.plantName,
    required this.actionLabel,
    required this.dueLabel,
    required this.overdueDays,
  });

  final String plantName;
  final String actionLabel;
  final String dueLabel;
  final int overdueDays;
}

/// Assembled digest for display or sharing as text.
class DigestSummary {
  const DigestSummary({
    required this.items,
    required this.overdueCount,
    required this.dueTodayCount,
    required this.generatedAt,
    required this.isQuietNow,
    required this.nextDelivery,
  });

  final List<DigestItem> items;
  final int overdueCount;
  final int dueTodayCount;
  final DateTime generatedAt;
  final bool isQuietNow;
  final DateTime nextDelivery;
}
