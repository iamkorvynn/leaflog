import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/logic/digest_logic.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/digest_records.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';

ScheduledTask _task(String name, DateTime due, {int overdue = 0}) {
  final plant = PlantRecord(
    id: 1,
    name: name,
    lightLevel: LightLevel.medium,
    waterIntervalDays: 7,
    createdAt: DateTime(2026, 12, 1),
    updatedAt: DateTime(2026, 12, 1),
  );
  final schedule = CareScheduleRecord(
    id: 1,
    plantId: 1,
    actionType: CareActionType.water,
    intervalDays: 7,
    nextDueAt: due,
  );
  return ScheduledTask(
    plant: plant,
    schedule: schedule,
    status: overdue > 0 ? DueStatus.overdue : DueStatus.dueToday,
    effectiveDueDate: due,
    overdueDays: overdue,
    daysUntilDue: -overdue,
  );
}

void main() {
  const overnight = QuietHours(
    enabled: true,
    startHour: 22,
    startMinute: 0,
    endHour: 7,
    endMinute: 0,
  );

  test('quiet hours wrap midnight', () {
    expect(overnight.wrapsMidnight, isTrue);
    expect(overnight.contains(DateTime(2026, 12, 24, 23)), isTrue);
    expect(overnight.contains(DateTime(2026, 12, 24, 6, 59)), isTrue);
    expect(overnight.contains(DateTime(2026, 12, 24, 7)), isFalse);
    expect(overnight.contains(DateTime(2026, 12, 24, 12)), isFalse);
  });

  test('disabled quiet hours contain nothing; same start/end is all day', () {
    const off = QuietHours(
        enabled: false,
        startHour: 22,
        startMinute: 0,
        endHour: 7,
        endMinute: 0);
    expect(off.contains(DateTime(2026, 12, 24, 23)), isFalse);
    const allDay = QuietHours(
        enabled: true,
        startHour: 9,
        startMinute: 0,
        endHour: 9,
        endMinute: 0);
    expect(allDay.contains(DateTime(2026, 12, 24, 15)), isTrue);
  });

  test('nextDigestTime uses today then tomorrow', () {
    const prefs = UserPreferences(reminderHour: 9, reminderMinute: 0);
    expect(DigestLogic.nextDigestTime(prefs, DateTime(2026, 12, 24, 8)),
        DateTime(2026, 12, 24, 9));
    expect(DigestLogic.nextDigestTime(prefs, DateTime(2026, 12, 24, 10)),
        DateTime(2026, 12, 25, 9));
  });

  test('digest inside quiet hours is held until they end', () {
    const prefs = UserPreferences(
      reminderHour: 6,
      reminderMinute: 30,
      quietHoursEnabled: true,
      quietStartHour: 22,
      quietEndHour: 7,
    );
    expect(DigestLogic.nextDigestTime(prefs, DateTime(2026, 12, 24, 5)),
        DateTime(2026, 12, 24, 7));
  });

  test('buildDigest combines actionable and due-tomorrow only', () {
    final now = DateTime(2026, 12, 24, 9);
    final summary = DigestLogic.buildDigest(
      actionable: [
        _task('Fern', DateTime(2026, 12, 22), overdue: 2),
        _task('Ivy', DateTime(2026, 12, 24)),
      ],
      upcoming: [
        _task('Palm', DateTime(2026, 12, 25)),
        _task('Fig', DateTime(2026, 12, 28)),
      ],
      prefs: const UserPreferences(),
      now: now,
    );
    expect(summary.items.length, 3);
    expect(summary.overdueCount, 1);
    expect(summary.dueTodayCount, 1);
    expect(DigestLogic.headline(summary),
        '1 overdue · 1 due today · 1 due tomorrow');
    expect(DigestLogic.digestText(summary), contains('Water Fern'));
  });

  test('empty digest headline and labels', () {
    final now = DateTime(2026, 12, 24, 9);
    final summary = DigestLogic.buildDigest(
      actionable: const [],
      upcoming: const [],
      prefs: const UserPreferences(),
      now: now,
    );
    expect(DigestLogic.headline(summary), contains('All caught up'));
    expect(DigestLogic.dueLabelFor(_task('A', now), now), 'due today');
    expect(
      DigestLogic.dueLabelFor(
          _task('A', DateTime(2026, 12, 23), overdue: 1), now),
      '1 day overdue',
    );
  });

  test('time formatting pads and clamps', () {
    expect(DigestLogic.formatTimeOfDay(9, 5), '09:05');
    expect(DigestLogic.formatTimeOfDay(99, 99), '23:59');
  });
}
