import 'package:material_ui/material_ui.dart';

import '../widgets/phosphor_shim.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/seasonal_records.dart';
import '../domain/models/units.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import 'about_licences_screen.dart';
import 'digest_screen.dart';
import 'export_screen.dart';
import 'history_stats_screen.dart';

/// Profile & settings screen: theme, units, reminder preference (explicitly
/// preference-only), JSON export/import with strict validation, clear data,
/// stats link, and about/licences.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _exportJson(BuildContext context) async {
    final controller = LeafLogScope.of(context);
    final json = await controller.exportBackupJson();
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Export backup JSON'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'All plants, schedules, history, growth notes, and settings in a validated JSON snapshot.',
              ),
              const SizedBox(height: 12),
              Container(
                height: 200,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    json,
                    style: const TextStyle(
                      fontSize: 11,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Future<void> _importJson(BuildContext context) async {
    final controller = LeafLogScope.of(context);
    final textCtrl = TextEditingController();
    List<String> errors = const [];

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final theme = Theme.of(context);
          return AlertDialog(
            title: const Text('Import backup JSON'),
            content: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Paste a LeafLog JSON backup. It will be validated before replacing local data.',
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: textCtrl,
                      minLines: 5,
                      maxLines: 10,
                      decoration: const InputDecoration(
                        hintText: '{"app": "LeafLog", "schemaVersion": 1, ...}',
                      ),
                    ),
                    if (errors.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.errorContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final err in errors.take(5))
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text(
                                  '• $err',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onErrorContainer,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  final result = await controller.importBackupJson(
                    textCtrl.text,
                  );
                  if (!result.isValid) {
                    setModalState(() => errors = result.errors);
                    return;
                  }
                  if (!ctx.mounted) return;
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Imported ${result.backup!.plants.length} plants successfully.',
                      ),
                    ),
                  );
                },
                child: const Text('Validate & import'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmClearAll(BuildContext context) async {
    final controller = LeafLogScope.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear all plant data?'),
        content: const Text(
          'This permanently deletes all plants, schedules, care history, and growth notes on this device. Export a JSON backup first if you want a copy.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Clear all'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    await controller.clearAllData();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All local plant data cleared.')),
    );
  }

  Future<void> _pickReminderTime(BuildContext context) async {
    final controller = LeafLogScope.of(context);
    final prefs = controller.preferences;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: prefs.reminderHour,
        minute: prefs.reminderMinute,
      ),
    );
    if (picked != null) {
      await controller.updatePreferences(
        prefs.copyWith(
          reminderHour: picked.hour,
          reminderMinute: picked.minute,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final prefs = controller.preferences;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            LeafTheme.screenPadding,
            16,
            LeafTheme.screenPadding,
            100,
          ),
          children: [
            Text('Profile & settings', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 18),
            FadeSlideEntrance(
              child: Card(
                color: scheme.surfaceContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: LeafColors.sage.withValues(alpha: 0.32),
                        ),
                        child: Center(
                          child: LeafIcons.duotone(
                            PhosphorIconsDuotone.plant,
                            size: 26,
                            primaryColor: scheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${controller.activePlants.length} active plants',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              '${controller.logs.length} care entries · Stored locally on device',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 40),
              child: Card(
                color: scheme.surfaceContainer,
                child: ListTile(
                  leading: LeafIcons.duotone(
                    PhosphorIconsDuotone.chartBar,
                    size: 22,
                    primaryColor: scheme.primary,
                  ),
                  title: const Text('History & stats'),
                  subtitle: const Text('Weekly rhythm, streaks, and care log'),
                  trailing: const PhosphorIcon(
                    PhosphorIconsRegular.caretRight,
                    size: 18,
                  ),
                  onTap: () => Navigator.of(context).push(
                    LeafPageRoute(builder: (_) => const HistoryStatsScreen()),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 60),
              child: Card(
                color: scheme.surfaceContainer,
                child: ListTile(
                  leading: LeafIcons.duotone(
                    PhosphorIconsDuotone.bell,
                    size: 22,
                    primaryColor: scheme.primary,
                  ),
                  title: const Text('Reminder digest & quiet hours'),
                  subtitle: const Text('Daily summary preview and hold times'),
                  trailing: const PhosphorIcon(
                    PhosphorIconsRegular.caretRight,
                    size: 18,
                  ),
                  onTap: () => Navigator.of(context).push(
                    LeafPageRoute(builder: (_) => const DigestScreen()),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Appearance', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            SegmentedButton<AppThemeChoice>(
              segments: const [
                ButtonSegment(
                  value: AppThemeChoice.system,
                  label: Text('System'),
                  icon: PhosphorIcon(PhosphorIconsRegular.gear, size: 16),
                ),
                ButtonSegment(
                  value: AppThemeChoice.light,
                  label: Text('Light'),
                  icon: PhosphorIcon(PhosphorIconsRegular.sun, size: 16),
                ),
                ButtonSegment(
                  value: AppThemeChoice.dark,
                  label: Text('Dark'),
                  icon: PhosphorIcon(PhosphorIconsRegular.moon, size: 16),
                ),
              ],
              selected: {prefs.themeMode},
              onSelectionChanged: (selected) {
                controller.updatePreferences(
                  prefs.copyWith(themeMode: selected.first),
                );
              },
            ),
            const SizedBox(height: 22),
            Text('Units', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            SegmentedButton<UnitSystem>(
              segments: const [
                ButtonSegment(
                  value: UnitSystem.metric,
                  label: Text('Metric (cm, °C)'),
                ),
                ButtonSegment(
                  value: UnitSystem.imperial,
                  label: Text('Imperial (in, °F)'),
                ),
              ],
              selected: {prefs.unitSystem},
              onSelectionChanged: (selected) {
                controller.updatePreferences(
                  prefs.copyWith(unitSystem: selected.first),
                );
              },
            ),
            const SizedBox(height: 22),
            Text('Hemisphere', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                for (final hemisphere in Hemisphere.values)
                  ChoiceChip(
                    selected:
                        (Hemisphere.tryParse(prefs.hemisphere) ??
                            Hemisphere.northern) ==
                        hemisphere,
                    label: Text(hemisphere.label),
                    onSelected: (_) {
                      controller.updatePreferences(
                        prefs.copyWith(hemisphere: hemisphere.storageKey),
                      );
                    },
                  ),
              ],
            ),
            const SizedBox(height: 22),
            Text('Reminders', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            Card(
              color: scheme.surfaceContainer,
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: LeafIcons.duotone(
                      prefs.notificationsEnabled
                          ? PhosphorIconsDuotone.bell
                          : PhosphorIconsDuotone.bellSlash,
                      size: 22,
                      primaryColor: scheme.primary,
                    ),
                    title: const Text('Reminder preference'),
                    subtitle: const Text(
                      'Saved locally only — system push scheduling is not enabled in v1.0.0.',
                    ),
                    value: prefs.notificationsEnabled,
                    onChanged: (value) {
                      controller.updatePreferences(
                        prefs.copyWith(notificationsEnabled: value),
                      );
                    },
                  ),
                  if (prefs.notificationsEnabled) ...[
                    const Divider(),
                    ListTile(
                      leading: const PhosphorIcon(
                        PhosphorIconsRegular.clock,
                        size: 20,
                      ),
                      title: const Text('Preferred reminder time'),
                      trailing: Text(
                        LeafDateUtils.formatTime24(
                          prefs.reminderHour,
                          prefs.reminderMinute,
                        ),
                        style: theme.textTheme.titleSmall,
                      ),
                      onTap: () => _pickReminderTime(context),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text('Data & backup', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            Card(
              color: scheme.surfaceContainer,
              child: Column(
                children: [
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.export,
                      size: 20,
                    ),
                    title: const Text('Export data as JSON'),
                    subtitle: const Text('View and copy your local snapshot'),
                    onTap: () => _exportJson(context),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.downloadSimple,
                      size: 20,
                    ),
                    title: const Text('Import data from JSON'),
                    subtitle: const Text(
                      'Validated before replacing local data',
                    ),
                    onTap: () => _importJson(context),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.fileText,
                      size: 20,
                    ),
                    title: const Text('Export & backup tools'),
                    subtitle: const Text(
                      'CSV export and restore validation',
                    ),
                    onTap: () => Navigator.of(context).push(
                      LeafPageRoute(builder: (_) => const ExportScreen()),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      size: 20,
                      color: scheme.error,
                    ),
                    title: Text(
                      'Clear all data',
                      style: TextStyle(color: scheme.error),
                    ),
                    subtitle: const Text('Delete every plant, log, and note'),
                    onTap: () => _confirmClearAll(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Card(
              color: scheme.surfaceContainer,
              child: ListTile(
                leading: LeafIcons.duotone(
                  PhosphorIconsDuotone.info,
                  size: 22,
                  primaryColor: scheme.primary,
                ),
                title: const Text('About & licences'),
                subtitle: const Text('LeafLog v1.0.0 · Local-only & private'),
                trailing: const PhosphorIcon(
                  PhosphorIconsRegular.caretRight,
                  size: 18,
                ),
                onTap: () => Navigator.of(context).push(
                  LeafPageRoute(builder: (_) => const AboutLicencesScreen()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
