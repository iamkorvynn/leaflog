import 'package:material_ui/material_ui.dart';

import '../domain/logic/digest_logic.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/models/plant_records.dart';
import '../state/leaflog_controller.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/digest_widgets.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'digest_form.dart';

/// Reminder digest preview plus quiet-hours settings.
///
/// Reminders are preference-only in v1.0.0: LeafLog does not schedule
/// background notifications, and this screen says so plainly.
class DigestScreen extends StatelessWidget {
  const DigestScreen({super.key});

  Future<void> _pickTime(
    BuildContext context, {
    required int hour,
    required int minute,
    required void Function(int hour, int minute) onPicked,
  }) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: hour, minute: minute),
    );
    if (picked != null) onPicked(picked.hour, picked.minute);
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final prefs = controller.preferences;
    final theme = Theme.of(context);

    final upcoming = <ScheduledTask>[];
    for (final plant in controller.activePlants) {
      for (final schedule in controller.schedules) {
        if (schedule.plantId == plant.id && schedule.isEnabled) {
          upcoming.add(ScheduleCalculator.evaluateTask(
            plant,
            schedule,
            now: controller.now,
          ));
        }
      }
    }
    final summary = DigestLogic.buildDigest(
      actionable: controller.actionableTasks,
      upcoming: upcoming,
      prefs: prefs,
      now: controller.now,
    );

    void save({
      bool? digestEnabled,
      bool? quietHoursEnabled,
      int? quietStartHour,
      int? quietStartMinute,
      int? quietEndHour,
      int? quietEndMinute,
      int? reminderHour,
      int? reminderMinute,
    }) {
      controller.updatePreferences(prefs.copyWith(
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

    return Scaffold(
      appBar: AppBar(title: const Text('Reminder digest')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          FadeSlideEntrance(child: NextDigestBanner(summary: summary)),
          const SizedBox(height: 12),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 40),
            child: Text(
              'LeafLog reminders are preference-only in this version: no '
              'background notifications are scheduled. The digest below is '
              'a live preview of what would be sent.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 16),
          if (summary.items.isEmpty)
            const LeafEmptyState(
              illustration: LeafIllustrationKind.allDone,
              title: 'Nothing due',
              message: 'No care is overdue, due today, or due tomorrow.',
            )
          else
            for (var i = 0; i < summary.items.length; i++)
              FadeSlideEntrance(
                delay: Duration(milliseconds: 40 * i),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: DigestItemTile(item: summary.items[i]),
                ),
              ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            onPressed: () =>
                showDigestPreviewSheet(context, summary: summary),
            icon: const PhosphorIcon(PhosphorIconsRegular.fileText, size: 18),
            label: const Text('Preview as text'),
          ),
          const SizedBox(height: 24),
          Text('Digest settings', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          QuietHoursCard(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Daily digest'),
                  subtitle: const Text('One summary instead of many nudges'),
                  value: prefs.digestEnabled,
                  onChanged: (v) => save(digestEnabled: v),
                ),
                ListTile(
                  leading:
                      const PhosphorIcon(PhosphorIconsRegular.clock, size: 20),
                  title: const Text('Digest time'),
                  trailing: Text(DigestLogic.formatTimeOfDay(
                      prefs.reminderHour, prefs.reminderMinute)),
                  onTap: () => _pickTime(
                    context,
                    hour: prefs.reminderHour,
                    minute: prefs.reminderMinute,
                    onPicked: (h, m) =>
                        save(reminderHour: h, reminderMinute: m),
                  ),
                ),
                SwitchListTile(
                  title: const Text('Quiet hours'),
                  subtitle:
                      const Text('Hold the digest until quiet hours end'),
                  value: prefs.quietHoursEnabled,
                  onChanged: (v) => save(quietHoursEnabled: v),
                ),
                ListTile(
                  leading:
                      const PhosphorIcon(PhosphorIconsRegular.moon, size: 20),
                  title: const Text('Quiet from'),
                  trailing: Text(DigestLogic.formatTimeOfDay(
                      prefs.quietStartHour, prefs.quietStartMinute)),
                  onTap: () => _pickTime(
                    context,
                    hour: prefs.quietStartHour,
                    minute: prefs.quietStartMinute,
                    onPicked: (h, m) =>
                        save(quietStartHour: h, quietStartMinute: m),
                  ),
                ),
                ListTile(
                  leading:
                      const PhosphorIcon(PhosphorIconsRegular.sun, size: 20),
                  title: const Text('Quiet until'),
                  trailing: Text(DigestLogic.formatTimeOfDay(
                      prefs.quietEndHour, prefs.quietEndMinute)),
                  onTap: () => _pickTime(
                    context,
                    hour: prefs.quietEndHour,
                    minute: prefs.quietEndMinute,
                    onPicked: (h, m) =>
                        save(quietEndHour: h, quietEndMinute: m),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
