import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/fertilizer_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/fertilizer_logic.dart';
import '../domain/models/fertilizer_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/fertilizer_widgets.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'fertilizer_form.dart';

/// Interactive fertilizer mix calculator paired with the feeding history log.
///
/// When [plantId] is provided, logs and summaries are filtered to that plant
/// and new entries default to it in the form.
class FertilizerScreen extends StatefulWidget {
  const FertilizerScreen({super.key, this.plantId});

  final int? plantId;

  @override
  State<FertilizerScreen> createState() => _FertilizerScreenState();
}

class _FertilizerScreenState extends State<FertilizerScreen> {
  Stream<List<FertilizerLogRecord>>? _stream;
  LeafLogController? _controller;
  int? _subscribedPlantId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller || _subscribedPlantId != widget.plantId) {
      _controller = controller;
      _subscribedPlantId = widget.plantId;
      _stream = controller.repository.watchFertilizerLogs(
        plantId: widget.plantId,
      );
    }
  }

  Future<void> _openForm({FertilizerMixSelection? mix}) async {
    await showFertilizerForm(
      context,
      initialPlantId: widget.plantId,
      initialConcentrationMlPerL: mix?.effectiveConcentrationMlPerL,
      initialVolumeMl: mix?.volumeMl,
    );
  }

  Future<void> _deleteWithUndo(
    LeafLogController controller,
    FertilizerLogRecord item,
  ) async {
    await controller.repository.deleteFertilizerLog(item.id);
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted ${item.productName}'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              controller.repository.addFertilizerLog(
                plantId: item.plantId,
                appliedAt: item.appliedAt,
                productName: item.productName,
                concentrationMlPerL: item.concentrationMlPerL,
                volumeMl: item.volumeMl,
                nitrogenPct: item.nitrogenPct,
                phosphorusPct: item.phosphorusPct,
                potassiumPct: item.potassiumPct,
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
    final hemisphere = controller.preferences.hemisphere;

    return StreamBuilder<List<FertilizerLogRecord>>(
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
                const Text('Fertilizer calculator'),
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
                  label: const Text('Log feeding'),
                )
              : null,
          body: _buildBody(
            context,
            controller: controller,
            snapshot: snapshot,
            scopedPlantName: scopedPlant?.name,
            fertilizeIntervalDays: scopedPlant?.fertilizeIntervalDays,
            now: now,
            hemisphere: hemisphere,
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required LeafLogController controller,
    required AsyncSnapshot<List<FertilizerLogRecord>> snapshot,
    required String? scopedPlantName,
    required int? fertilizeIntervalDays,
    required DateTime now,
    required String hemisphere,
  }) {
    if (snapshot.hasError) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.noResults,
        title: 'Could not load fertilizer logs',
        message: 'Something went wrong while reading saved feedings.',
        actionLabel: 'Retry',
        actionIcon: PhosphorIconsRegular.arrowCounterClockwise,
        onAction: () {
          setState(() {
            _stream = controller.repository.watchFertilizerLogs(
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

    final logs = snapshot.data ?? const <FertilizerLogRecord>[];
    final recommended = FertilizerLogic.recommendedStrength(
      now.month,
      hemisphere: hemisphere,
    );
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        LeafTheme.screenPadding,
        12,
        LeafTheme.screenPadding,
        104,
      ),
      children: [
        FadeSlideEntrance(
          child: MixCalculatorCard(
            recommendedStrength: recommended,
            onLogMix: (mix) => _openForm(mix: mix),
          ),
        ),
        if (logs.isEmpty) ...[
          const SizedBox(height: 16),
          LeafEmptyState(
            illustration: LeafIllustrationKind.emptyHistory,
            title: 'No feedings logged yet',
            message: scopedPlantName != null
                ? 'Calculate a mix above or log a feeding for $scopedPlantName.'
                : 'Calculate a mix above and tap "Log this mix" to start your feeding history.',
            actionLabel: 'Log feeding',
            onAction: _openForm,
          ),
        ] else ...[
          const SizedBox(height: LeafTheme.cardGap),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 50),
            child: _FertilizerSummaryCard(
              logs: logs,
              plantId: widget.plantId,
              fertilizeIntervalDays: fertilizeIntervalDays,
              now: now,
            ),
          ),
          const SizedBox(height: LeafTheme.sectionGap),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 85),
            child: Row(
              children: [
                Flexible(
                  child: Text('Feeding log', style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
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
              child: FertilizerLogTile(
                log: logs[i],
                now: now,
                plantName: widget.plantId == null
                    ? controller.plantById(logs[i].plantId)?.name
                    : null,
                onDelete: () => _deleteWithUndo(controller, logs[i]),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

class _FertilizerSummaryCard extends StatelessWidget {
  const _FertilizerSummaryCard({
    required this.logs,
    required this.plantId,
    required this.fertilizeIntervalDays,
    required this.now,
  });

  final List<FertilizerLogRecord> logs;
  final int? plantId;
  final int? fertilizeIntervalDays;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final avgInterval = FertilizerLogic.averageIntervalDays(
      logs,
      plantId: plantId,
    );
    final months = FertilizerLogic.monthlyTotals(logs, plantId: plantId);
    final latestMonth = months.isNotEmpty ? months.last : null;
    final totalNutrients = FertilizerLogic.sumNutrients(logs);

    final daysSince = plantId != null
        ? FertilizerLogic.daysSinceLastFeed(logs, plantId!, now)
        : math.max(
            0,
            LeafDateUtils.daysBetween(
              FertilizerLogic.sortNewestFirst(logs).first.appliedAt,
              now,
            ),
          );
    final isOverdue = plantId != null && fertilizeIntervalDays != null
        ? FertilizerLogic.isOverdueToFeed(
            logs,
            plantId!,
            intervalDays: fertilizeIntervalDays!,
            now: now,
          )
        : false;

    return Card(
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text('Summary', style: theme.textTheme.titleMedium),
                if (isOverdue)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.errorContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PhosphorIcon(
                          PhosphorIconsFill.warningCircle,
                          size: 13,
                          color: scheme.error,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Overdue',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onErrorContainer,
                            letterSpacing: 0.1,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MetricBlock(
                    label: 'Last feed',
                    value: daysSince ?? 0,
                    suffix: 'd ago',
                    customText: daysSince == 0 ? 'Today' : null,
                  ),
                ),
                Expanded(
                  child: _MetricBlock(
                    label: 'Avg interval',
                    value: avgInterval?.round() ?? 0,
                    suffix: 'd',
                    customText: avgInterval == null ? '—' : null,
                  ),
                ),
                Expanded(
                  child: _MetricBlock(
                    label: latestMonth != null
                        ? '${LeafDateUtils.shortMonth(latestMonth.month.month)} mix'
                        : 'Total mix',
                    value: (latestMonth?.totalVolumeMl ?? 0).round(),
                    suffix: ' mL',
                  ),
                ),
              ],
            ),
            if (!totalNutrients.isEmpty) ...[
              const SizedBox(height: 14),
              Divider(color: scheme.outlineVariant),
              const SizedBox(height: 12),
              Text(
                'Estimated nutrients applied (all logs)',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              NutrientBar(totals: totalNutrients),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricBlock extends StatelessWidget {
  const _MetricBlock({
    required this.label,
    required this.value,
    required this.suffix,
    this.customText,
  });

  final String label;
  final int value;
  final String suffix;
  final String? customText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 2),
        if (customText != null)
          Text(customText!, style: theme.textTheme.titleMedium)
        else
          AnimatedCounter(
            value: value,
            suffix: suffix,
            style: theme.textTheme.titleMedium,
          ),
      ],
    );
  }
}
