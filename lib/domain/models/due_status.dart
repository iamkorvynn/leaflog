/// Calculated urgency state for a plant or care schedule.
enum DueStatus {
  overdue,
  dueToday,
  dueSoon,
  upcoming,
  snoozed,
  disabled;

  String get label {
    switch (this) {
      case DueStatus.overdue:
        return 'Overdue';
      case DueStatus.dueToday:
        return 'Due today';
      case DueStatus.dueSoon:
        return 'Due soon';
      case DueStatus.upcoming:
        return 'Upcoming';
      case DueStatus.snoozed:
        return 'Snoozed';
      case DueStatus.disabled:
        return 'Paused';
    }
  }

  /// True when the task should appear in the actionable Today checklist.
  bool get isActionableNow =>
      this == DueStatus.overdue || this == DueStatus.dueToday;

  /// Severity rank (lower = more urgent).
  int get urgencyRank {
    switch (this) {
      case DueStatus.overdue:
        return 0;
      case DueStatus.dueToday:
        return 1;
      case DueStatus.dueSoon:
        return 2;
      case DueStatus.snoozed:
        return 3;
      case DueStatus.upcoming:
        return 4;
      case DueStatus.disabled:
        return 5;
    }
  }
}
