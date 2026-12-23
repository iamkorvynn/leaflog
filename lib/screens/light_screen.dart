import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/light_repository.dart';
import '../domain/logic/light_logic.dart';
import '../domain/models/light_level.dart';
import '../domain/models/light_records.dart';
import '../domain/models/plant_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/light_widgets.dart';
import '../widgets/phosphor_shim.dart';
import 'light_form.dart';

/// Light exposure log and adequacy analysis screen.
///
/// When [plantId] is provided, logs are filtered to that plant with an adequacy
/// summary header card; otherwise entries are grouped alphabetically by plant.
class LightScreen extends StatefulWidget {
  const LightScreen({super.key, this.plantId});

  final int? plantId;

  @override
  State<LightScreen> createState() => _LightScreenState();
}

class _LightScreenState extends State<LightScreen> {
  Stream<List<LightLogRecord>>? _stream;
  LeafLogController? _controller;
  int? _subscribedPlantId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller || _subscribedPlantId != widget.plantId) {
      _controller = controller;
      _subscribedPlantId = widget.plantId;
      _stream = controller.repository.watchLightLogs(plantId: widget.plantId);
    }
  }

  Future<void> _openForm() async {
    await showLightForm(
      context,
      initialPlantId: widget.plantId,
    );
  }

  Future<void> _deleteWithUndo(
    LeafLogController controller,
    LightLogRecord item,
  ) async {
    await controller.repository.deleteLightLog(item.id);
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Deleted light log'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              controller.repository.addLightLog(
                plantId: item.plantId,
                recordedAt: item.recordedAt,
                hoursOfLight: item.hoursOfLight,
                intensityLux: item.intensityLux,
                location: item.location,
                note: item.note,
              );
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final scopedPlant =
        widget.plantId != null ? controller.plantById(widget.plantId!) : null;
    final now = controller.now;

    return StreamBuilder<List<LightLogRecord>>(
      stream: _stream,
      builder: (context, snapshot) {
        final hasLogs =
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
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Light log'),
                if (scopedPlant != null)
                  Text(
                    scopedPlant.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
              ],
            ),
          ),
          floatingActionButton: hasLogs
              ? FloatingActionButton.extended(
                  onPressed: _openForm,
                  icon: const PhosphorIcon(PhosphorIconsRegular.plus, size: 18),
                  label: const Text('Log light'),
                )
              : null,
          body: _buildBody(
            context,
            controller: controller,
            snapshot: snapshot,
            scopedPlant: scopedPlant,
            now: now,
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required LeafLogController controller,
    required AsyncSnapshot<List<LightLogRecord>> snapshot,
    required PlantRecord? scopedPlant,
    required DateTime now,
  }) {
    if (snapshot.hasError) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.noResults,
        title: 'Could not load light logs',
        message: 'Something went wrong while reading saved light entries.',
        actionLabel: 'Retry',
        actionIcon: PhosphorIconsRegular.arrowCounterClockwise,
        onAction: () {
          setState(() {
            _stream = controller.repository.watchLightLogs(
              plantId: widget.plantId,
            );
          });
        },
      );
    }

    if (snapshot.connectionState == ConnectionState.waiting &&
        !snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    final logs = snapshot.data ?? const <LightLogRecord>[];
    if (logs.isEmpty) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.emptyHistory,
        title: 'No light logs yet',
        message: scopedPlant != null
            ? 'Record daily light hours for ${scopedPlant.name} to track adequacy.'
            : 'Log daily light exposure to compare each plant against its ideal target.',
        actionLabel: 'Log light',
        onAction: _openForm,
      );
    }

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final weeklyBuckets = LightLogic.weeklyHours(logs, weeks: 6, now: now);

    if (scopedPlant != null) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(
          LeafTheme.screenPadding,
          12,
          LeafTheme.screenPadding,
          104,
        ),
        children: [
          FadeSlideEntrance(
            child: AdequacyRingCard(
              plant: scopedPlant,
              logs: logs,
              now: now,
            ),
          ),
          const SizedBox(height: LeafTheme.cardGap),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 50),
            child: WeeklyLightBars(
              buckets: weeklyBuckets,
              targetRange: LightLogic.targetHoursRange(scopedPlant.lightLevel),
            ),
          ),
          const SizedBox(height: LeafTheme.sectionGap),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 85),
            child: Row(
              children: [
                Flexible(
                  child: Text('Entries', style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: AnimatedCounter(
                    value: logs.length,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < logs.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            FadeSlideEntrance(
              delay: Duration(milliseconds: 100 + math.min(i, 6) * 35),
              child: LightLogTile(
                log: logs[i],
                lightLevel: scopedPlant.lightLevel,
                now: now,
                onDelete: () => _deleteWithUndo(controller, logs[i]),
              ),
            ),
          ],
        ],
      );
    }

    // Global mode: group logs by owning plant name (sorted alphabetically).
    final grouped = <int, List<LightLogRecord>>{};
    for (final log in logs) {
      grouped.putIfAbsent(log.plantId, () => []).add(log);
    }
    final sortedGroups = grouped.entries.toList()
      ..sort((a, b) {
        final nameA = controller.plantById(a.key)?.name ?? 'Plant ${a.key}';
        final nameB = controller.plantById(b.key)?.name ?? 'Plant ${b.key}';
        return nameA.toLowerCase().compareTo(nameB.toLowerCase());
      });

    var tileCounter = 0;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        LeafTheme.screenPadding,
        12,
        LeafTheme.screenPadding,
        104,
      ),
      children: [
        FadeSlideEntrance(
          child: WeeklyLightBars(
            buckets: weeklyBuckets,
            title: 'Weekly light hours (all plants)',
          ),
        ),
        for (var g = 0; g < sortedGroups.length; g++) ...[
          const SizedBox(height: LeafTheme.sectionGap),
          Builder(
            builder: (context) {
              final plantId = sortedGroups[g].key;
              final plantLogs = sortedGroups[g].value;
              final plant = controller.plantById(plantId);
              final plantName = plant?.name ?? 'Unknown plant';
              final lightLevel = plant?.lightLevel ?? LightLevel.medium;
              final summary = plant != null
                  ? LightLogic.adequacySummary(plantLogs, plant, now: now)
                  : null;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeSlideEntrance(
                    delay: Duration(milliseconds: 50 + math.min(g, 5) * 40),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plantName,
                                style: theme.textTheme.titleLarge,
                              ),
                              Text(
                                '${lightLevel.label} · Target ${LightLogic.targetHoursRange(lightLevel).label}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (summary != null)
                          LightAdequacyChip(
                            adequacy: summary.dominantAdequacy,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (var i = 0; i < plantLogs.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    FadeSlideEntrance(
                      delay: Duration(
                        milliseconds: 80 + math.min(tileCounter++, 8) * 35,
                      ),
                      child: LightLogTile(
                        log: plantLogs[i],
                        lightLevel: lightLevel,
                        now: now,
                        onDelete: () =>
                            _deleteWithUndo(controller, plantLogs[i]),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}
