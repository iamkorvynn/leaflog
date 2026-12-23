import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/seasonal_repository.dart';
import '../domain/logic/seasonal_logic.dart';
import '../domain/models/seasonal_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/seasonal_widgets.dart';
import 'add_edit_plant_screen.dart';
import 'plant_detail_screen.dart';
import 'seasonal_form.dart';

/// Seasonal care calendar showing current season progress, hemisphere toggle,
/// seasonal care focus, and upcoming care tasks across the next 60 days.
class SeasonalScreen extends StatefulWidget {
  const SeasonalScreen({super.key, this.plantId});

  final int? plantId;

  @override
  State<SeasonalScreen> createState() => _SeasonalScreenState();
}

class _SeasonalScreenState extends State<SeasonalScreen> {
  static const int _daysAhead = 60;

  Future<List<SeasonalTask>>? _tasksFuture;
  LeafLogController? _controller;
  String? _lastQueryKey;

  void _ensureTasksLoaded(LeafLogController controller, Hemisphere hemisphere) {
    final key =
        '${hemisphere.storageKey}|${widget.plantId}|${controller.plants.length}|${controller.schedules.length}|${controller.schedules.map((s) => '${s.id}:${s.nextDueAt.millisecondsSinceEpoch}:${s.snoozedUntil?.millisecondsSinceEpoch}:${s.isEnabled}').join(',')}';
    if (_controller == controller &&
        _lastQueryKey == key &&
        _tasksFuture != null) {
      return;
    }
    _controller = controller;
    _lastQueryKey = key;
    _tasksFuture = controller.repository.upcomingTasks(
      daysAhead: _daysAhead,
      hemisphere: hemisphere,
      plantId: widget.plantId,
    );
  }

  void _retryLoad(LeafLogController controller, Hemisphere hemisphere) {
    setState(() {
      _lastQueryKey = null;
      _ensureTasksLoaded(controller, hemisphere);
    });
  }

  Future<void> _selectHemisphere(
    LeafLogController controller,
    Hemisphere next,
  ) async {
    final prefs = controller.preferences;
    if (prefs.hemisphere == next.storageKey) return;
    await controller.updatePreferences(
      prefs.copyWith(hemisphere: next.storageKey),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final prefs = controller.preferences;
    final hemisphere =
        Hemisphere.tryParse(prefs.hemisphere) ?? Hemisphere.northern;
    final now = controller.now;
    final currentSeason = SeasonalLogic.seasonForDate(now, hemisphere);
    final progress = SeasonalLogic.seasonProgress(now, hemisphere);
    final nextStart = SeasonalLogic.nextSeasonStart(now, hemisphere);
    final daysRemaining = SeasonalLogic.daysUntilNextSeason(now, hemisphere);
    final scopedPlant = widget.plantId == null
        ? null
        : controller.plantById(widget.plantId!);

    _ensureTasksLoaded(controller, hemisphere);

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
          icon: const PhosphorIcon(PhosphorIconsRegular.arrowLeft, size: 22),
        ),
        title: Text(
          scopedPlant != null ? scopedPlant.name : 'Seasonal calendar',
        ),
        actions: [
          IconButton(
            tooltip: 'Seasonal care guide',
            onPressed: () => showSeasonGuide(
              context,
              hemisphere: hemisphere,
              currentSeason: currentSeason,
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.info, size: 22),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          LeafTheme.screenPadding,
          12,
          LeafTheme.screenPadding,
          40,
        ),
        children: [
          FadeSlideEntrance(
            child: SeasonHeaderCard(
              season: currentSeason,
              hemisphere: hemisphere,
              progress: progress,
              daysRemaining: daysRemaining,
              nextSeasonStart: nextStart,
              now: now,
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 40),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Hemisphere',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                for (final option in Hemisphere.values)
                  ChoiceChip(
                    selected: hemisphere == option,
                    label: Text(option.label),
                    onSelected: (_) => _selectHemisphere(controller, option),
                  ),
              ],
            ),
          ),
          const SizedBox(height: LeafTheme.cardGap),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 70),
            child: SeasonalCareFocusCard(season: currentSeason),
          ),
          const SizedBox(height: LeafTheme.sectionGap),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 100),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Next $_daysAhead days',
                    style: theme.textTheme.headlineSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (controller.plants.isEmpty ||
              (widget.plantId != null && scopedPlant == null))
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 120),
              child: LeafEmptyState(
                illustration: LeafIllustrationKind.emptyGarden,
                title: 'No plants yet',
                message:
                    'Add a plant to see your upcoming $_daysAhead-day seasonal care calendar.',
                actionLabel: 'Add plant',
                onAction: () {
                  Navigator.of(context).push(
                    LeafPageRoute(builder: (_) => const AddEditPlantScreen()),
                  );
                },
                floatIllustration: false,
              ),
            )
          else
            FutureBuilder<List<SeasonalTask>>(
              future: _tasksFuture,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return LeafEmptyState(
                    illustration: LeafIllustrationKind.noResults,
                    title: 'Could not load calendar',
                    message: 'Something went wrong while computing upcoming care tasks.',
                    actionLabel: 'Retry',
                    actionIcon: PhosphorIconsRegular.arrowCounterClockwise,
                    onAction: () => _retryLoad(controller, hemisphere),
                    floatIllustration: false,
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 36),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                final tasks = snapshot.data ?? const <SeasonalTask>[];
                if (tasks.isEmpty) {
                  return const LeafEmptyState(
                    illustration: LeafIllustrationKind.allDone,
                    title: 'No upcoming tasks',
                    message:
                        'Nothing is scheduled in the next $_daysAhead days.',
                    floatIllustration: false,
                  );
                }

                final grouped = SeasonalLogic.tasksByMonth(tasks);
                final entries = grouped.entries.toList();
                var itemIndex = 0;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var m = 0; m < entries.length; m++) ...[
                      if (m > 0) const SizedBox(height: 22),
                      FadeSlideEntrance(
                        delay: Duration(
                          milliseconds: 120 + math.min(itemIndex++, 8) * 30,
                        ),
                        child: MonthSectionHeader(
                          monthDate: entries[m].key,
                          taskCount: entries[m].value.length,
                        ),
                      ),
                      const SizedBox(height: 10),
                      for (var t = 0; t < entries[m].value.length; t++) ...[
                        if (t > 0) const SizedBox(height: 10),
                        FadeSlideEntrance(
                          delay: Duration(
                            milliseconds: 130 + math.min(itemIndex++, 10) * 30,
                          ),
                          child: SeasonalTaskTile(
                            task: entries[m].value[t],
                            now: now,
                            onTap: widget.plantId == entries[m].value[t].plantId
                                ? null
                                : () {
                                    Navigator.of(context).push(
                                      LeafPageRoute(
                                        builder: (_) => PlantDetailScreen(
                                          plantId: entries[m].value[t].plantId,
                                        ),
                                      ),
                                    );
                                  },
                          ),
                        ),
                      ],
                    ],
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}
