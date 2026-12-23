import '../../data/leaflog_repository.dart';
import '../models/digest_records.dart';
import '../models/plant_records.dart';
import 'date_utils.dart';

/// Reminder digest assembly and quiet-hours scheduling.
///
/// LeafLog reminders are preference-only in v1.0.0 (no background push);
/// this logic computes when a digest *would* be delivered and what it
/// would contain, so the preview is always honest.
abstract final class DigestLogic {
  static QuietHours quietHoursFromPreferences(UserPreferences prefs) {
    return QuietHours(
      enabled: prefs.quietHoursEnabled,
      startHour: prefs.quietStartHour,
      startMinute: prefs.quietStartMinute,
      endHour: prefs.quietEndHour,
      endMinute: prefs.quietEndMinute,
    );
  }

  static String formatTimeOfDay(int hour, int minute) {
    final h = hour.clamp(0, 23).toString().padLeft(2, '0');
    final m = minute.clamp(0, 59).toString().padLeft(2, '0');
    return '$h:$m';
  }

  static String formatDateTime(DateTime time) {
    final day = time.day.toString().padLeft(2, '0');
    final month = time.month.toString().padLeft(2, '0');
    return '$day/$month ${formatTimeOfDay(time.hour, time.minute)}';
  }

  /// Next digest delivery: the reminder time today (or tomorrow if it has
  /// passed), pushed to the end of quiet hours when it would land inside.
  static DateTime nextDigestTime(UserPreferences prefs, DateTime now) {
    var candidate = DateTime(
      now.year,
      now.month,
      now.day,
      prefs.reminderHour.clamp(0, 23),
      prefs.reminderMinute.clamp(0, 59),
    );
    if (!candidate.isAfter(now)) {
      candidate = candidate.add(const Duration(days: 1));
    }
    final quiet = quietHoursFromPreferences(prefs);
    if (quiet.contains(candidate)) {
      candidate = _quietEndAfter(quiet, candidate);
    }
    return candidate;
  }

  static DateTime _quietEndAfter(QuietHours quiet, DateTime time) {
    var end = DateTime(
      time.year,
      time.month,
      time.day,
      quiet.endHour.clamp(0, 23),
      quiet.endMinute.clamp(0, 59),
    );
    if (!end.isAfter(time)) {
      end = end.add(const Duration(days: 1));
    }
    return end;
  }

  static String dueLabelFor(ScheduledTask task, DateTime now) {
    if (task.overdueDays > 0) {
      return task.overdueDays == 1
          ? '1 day overdue'
          : '${task.overdueDays} days overdue';
    }
    final days = LeafDateUtils.daysBetween(now, task.effectiveDueDate);
    if (days <= 0) return 'due today';
    if (days == 1) return 'due tomorrow';
    return 'due in $days days';
  }

  /// Builds a digest from actionable tasks plus anything due tomorrow.
  static DigestSummary buildDigest({
    required List<ScheduledTask> actionable,
    required List<ScheduledTask> upcoming,
    required UserPreferences prefs,
    required DateTime now,
  }) {
    final tomorrow = LeafDateUtils.addDays(now, 1);
    final dueTomorrow = upcoming.where(
      (t) => LeafDateUtils.isSameDay(t.effectiveDueDate, tomorrow),
    );
    final tasks = [...actionable, ...dueTomorrow];
    final items = tasks
        .map((t) => DigestItem(
              plantName: t.plant.name,
              actionLabel: t.schedule.actionType.label,
              dueLabel: dueLabelFor(t, now),
              overdueDays: t.overdueDays,
            ))
        .toList();
    return DigestSummary(
      items: items,
      overdueCount: actionable.where((t) => t.overdueDays > 0).length,
      dueTodayCount: actionable.where((t) => t.overdueDays == 0).length,
      generatedAt: now,
      isQuietNow: quietHoursFromPreferences(prefs).contains(now),
      nextDelivery: nextDigestTime(prefs, now),
    );
  }

  static String headline(DigestSummary summary) {
    if (summary.items.isEmpty) return 'All caught up — nothing due.';
    final parts = <String>[];
    if (summary.overdueCount > 0) {
      parts.add('${summary.overdueCount} overdue');
    }
    if (summary.dueTodayCount > 0) {
      parts.add('${summary.dueTodayCount} due today');
    }
    final tomorrow =
        summary.items.length - summary.overdueCount - summary.dueTodayCount;
    if (tomorrow > 0) parts.add('$tomorrow due tomorrow');
    return parts.join(' · ');
  }

  /// Plain-text digest, suitable for copying into another app.
  static String digestText(DigestSummary summary) {
    final buffer = StringBuffer()
      ..writeln('LeafLog reminder digest')
      ..writeln(headline(summary));
    for (final item in summary.items) {
      buffer.writeln(
          '- ${item.actionLabel} ${item.plantName} (${item.dueLabel})');
    }
    buffer.write(
        'Next digest: ${formatDateTime(summary.nextDelivery)}');
    return buffer.toString();
  }
}
