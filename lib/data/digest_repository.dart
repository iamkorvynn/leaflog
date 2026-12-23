import '../domain/logic/digest_logic.dart';
import '../domain/models/digest_records.dart';
import 'leaflog_repository.dart';

/// Repository extension for digest and quiet-hours preferences.
extension DigestRepositoryExtension on LeafLogRepository {
  Stream<UserPreferences> watchDigestPreferences() => watchSettings();

  Future<QuietHours> getQuietHours() async {
    return DigestLogic.quietHoursFromPreferences(await getSettings());
  }

  /// Saves digest-related fields while preserving every other preference.
  Future<void> saveDigestPreferences({
    bool? digestEnabled,
    bool? quietHoursEnabled,
    int? quietStartHour,
    int? quietStartMinute,
    int? quietEndHour,
    int? quietEndMinute,
    int? reminderHour,
    int? reminderMinute,
  }) async {
    final current = await getSettings();
    await saveSettings(current.copyWith(
      digestEnabled: digestEnabled,
      quietHoursEnabled: quietHoursEnabled,
      quietStartHour: quietStartHour,
      quietStartMinute: quietStartMinute,
      quietEndHour: quietEndHour,
      quietEndMinute: quietEndMinute,
      reminderHour: reminderHour,
      reminderMinute: reminderMinute,
    ));
  }
}
