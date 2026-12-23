import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/digest_repository.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/app_preferences.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => DateTime(2026, 12, 24, 9));
  });
  tearDown(() => db.close());

  test('defaults: digest and quiet hours off, 22:00-07:00 window', () async {
    final quiet = await repo.getQuietHours();
    expect(quiet.enabled, isFalse);
    expect(quiet.startHour, 22);
    expect(quiet.endHour, 7);
  });

  test('saveDigestPreferences persists and preserves other settings',
      () async {
    await repo.saveSettings(
      const UserPreferences(themeMode: AppThemeChoice.dark),
    );
    await repo.saveDigestPreferences(
      digestEnabled: true,
      quietHoursEnabled: true,
      quietStartHour: 21,
      quietStartMinute: 30,
      reminderHour: 8,
    );
    final prefs = await repo.getSettings();
    expect(prefs.themeMode, AppThemeChoice.dark);
    expect(prefs.digestEnabled, isTrue);
    expect(prefs.quietHoursEnabled, isTrue);
    expect(prefs.quietStartHour, 21);
    expect(prefs.quietStartMinute, 30);
    expect(prefs.reminderHour, 8);
  });

  test('watchDigestPreferences emits updates', () async {
    final first = await repo.watchDigestPreferences().first;
    expect(first.digestEnabled, isFalse);
    await repo.saveDigestPreferences(digestEnabled: true);
    final next = await repo.watchDigestPreferences().first;
    expect(next.digestEnabled, isTrue);
  });
}
