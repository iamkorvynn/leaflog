import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/weather_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/weather_logic.dart';
import '../domain/models/care_action.dart';
import '../domain/models/plant_records.dart';
import '../domain/models/weather_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/weather_widgets.dart';
import 'weather_form.dart';

/// Manual weather log and watering forecast adjustment screen.
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Stream<List<WeatherEntryRecord>>? _stream;
  LeafLogController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller) {
      _controller = controller;
      _stream = controller.repository.watchWeatherEntries();
    }
  }

  Future<void> _openForm() async {
    await showWeatherEntryForm(context);
  }

  Future<void> _deleteWithUndo(
    LeafLogController controller,
    WeatherEntryRecord entry,
  ) async {
    await controller.repository.deleteWeatherEntry(entry.id);
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted ${entry.condition.label.toLowerCase()} entry'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              controller.repository.addWeatherEntry(
                recordedAt: entry.recordedAt,
                condition: entry.condition,
                tempC: entry.tempC,
                humidityPct: entry.humidityPct,
                rainfallMm: entry.rainfallMm,
                note: entry.note,
              );
            },
          ),
        ),
      );
  }

  List<({PlantRecord plant, CareScheduleRecord schedule})>
      _activeWaterSchedules(LeafLogController controller) {
    final activeIds = {for (final p in controller.activePlants) p.id: p};
    final result = <({PlantRecord plant, CareScheduleRecord schedule})>[];
    for (final s in controller.schedules) {
      if (s.actionType == CareActionType.water && s.isEnabled) {
        final plant = activeIds[s.plantId];
        if (plant != null) {
          result.add((plant: plant, schedule: s));
        }
      }
    }
    return result;
  }

  Future<void> _applyToWatering(
    LeafLogController controller,
    WateringAdjustment adjustment,
  ) async {
    if (adjustment.days <= 0) {
      final message = adjustment.isStale
          ? 'No delay applied because your weather log is stale. Log fresh conditions first.'
          : adjustment.days == 0
              ? 'No delay applied — current weather keeps your watering schedule unchanged.'
              : 'No delay applied — the forecast is ${adjustment.days}d, so consider checking soil moisture sooner instead of snoozing.';
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('No delay applied'),
          content: Text(message),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Got it'),
            ),
          ],
        ),
      );
      return;
    }

    final targets = _activeWaterSchedules(controller);
    if (targets.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('No active plant watering schedules to adjust.'),
          ),
        );
      return;
    }

    final daysLabel =
        '${adjustment.days} ${adjustment.days == 1 ? 'day' : 'days'}';
    final countLabel =
        '${targets.length} ${targets.length == 1 ? 'plant watering schedule' : 'plant watering schedules'}';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Apply to watering?'),
        content: Text(
          'Snooze $countLabel by +$daysLabel based on your recent weather observations?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('Snooze +${adjustment.days}d'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    for (final target in targets) {
      await controller.snoozeSchedule(
        target.schedule.id,
        days: adjustment.days,
      );
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Snoozed $countLabel by +$daysLabel.'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final now = controller.now;

    return StreamBuilder<List<WeatherEntryRecord>>(
      stream: _stream,
      builder: (context, snapshot) {
        final hasEntries =
            snapshot.hasData && (snapshot.data?.isNotEmpty ?? false);

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).pop(),
              icon: const PhosphorIcon(
                PhosphorIconsRegular.arrowLeft,
                size: 22,
              ),
            ),
            title: const Text('Weather & forecast'),
          ),
          floatingActionButton: hasEntries
              ? FloatingActionButton.extended(
                  onPressed: _openForm,
                  icon: const PhosphorIcon(PhosphorIconsRegular.plus, size: 18),
                  label: const Text('Log weather'),
                )
              : null,
          body: _buildBody(
            context,
            controller: controller,
            snapshot: snapshot,
            now: now,
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required LeafLogController controller,
    required AsyncSnapshot<List<WeatherEntryRecord>> snapshot,
    required DateTime now,
  }) {
    if (snapshot.hasError) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.noResults,
        title: 'Could not load weather log',
        message: 'Something went wrong while reading saved observations.',
        actionLabel: 'Retry',
        actionIcon: PhosphorIconsRegular.arrowCounterClockwise,
        onAction: () {
          setState(() {
            _stream = controller.repository.watchWeatherEntries();
          });
        },
      );
    }

    if (snapshot.connectionState == ConnectionState.waiting &&
        !snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    final entries = snapshot.data ?? const <WeatherEntryRecord>[];
    if (entries.isEmpty) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.emptyHistory,
        title: 'No weather logged yet',
        message:
            'LeafLog never fetches or invents weather data. Log local conditions manually to estimate watering adjustments.',
        actionLabel: 'Log weather',
        onAction: _openForm,
      );
    }

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final sorted = WeatherLogic.sortNewestFirst(entries);
    final summary = WeatherLogic.summarizeWeather(sorted, now: now);
    final adjustment = WeatherLogic.wateringAdjustment(sorted, now: now);
    final targets = _activeWaterSchedules(controller);
    final forecasts = [
      for (final t in targets)
        WeatherLogic.forecastForPlant(t.plant, t.schedule, sorted, now: now),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        LeafTheme.screenPadding,
        12,
        LeafTheme.screenPadding,
        104,
      ),
      children: [
        FadeSlideEntrance(
          child: WeatherSummaryCard(
            summary: summary,
            entries: sorted,
            now: now,
            unitSystem: controller.unitSystem,
          ),
        ),
        const SizedBox(height: LeafTheme.cardGap),
        FadeSlideEntrance(
          delay: const Duration(milliseconds: 50),
          child: AdjustmentBanner(
            adjustment: adjustment,
            onApply: () => _applyToWatering(controller, adjustment),
          ),
        ),
        if (forecasts.isNotEmpty) ...[
          const SizedBox(height: LeafTheme.sectionGap),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 80),
            child: Text(
              'Plant forecasts',
              style: theme.textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 10),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 100),
            child: Card(
              color: scheme.surfaceContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    for (var i = 0; i < forecasts.length; i++) ...[
                      if (i > 0)
                        Divider(
                          color: scheme.outlineVariant,
                          indent: 16,
                          endIndent: 16,
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    forecasts[i].plant.name,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    forecasts[i].explanation,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.primaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                LeafDateUtils.formatShortDate(
                                  forecasts[i].adjustedDueDate,
                                  now: now,
                                ),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onPrimaryContainer,
                                  letterSpacing: 0.1,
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
          ),
        ],
        const SizedBox(height: LeafTheme.sectionGap),
        FadeSlideEntrance(
          delay: const Duration(milliseconds: 110),
          child: Row(
            children: [
              Text('Weather log', style: theme.textTheme.titleLarge),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: AnimatedCounter(
                  value: sorted.length,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < sorted.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          FadeSlideEntrance(
            delay: Duration(milliseconds: 130 + math.min(i, 6) * 35),
            child: WeatherEntryTile(
              entry: sorted[i],
              now: now,
              unitSystem: controller.unitSystem,
              onDelete: () => _deleteWithUndo(controller, sorted[i]),
            ),
          ),
        ],
      ],
    );
  }
}
