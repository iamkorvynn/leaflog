import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/propagation_repository.dart';
import '../domain/logic/propagation_logic.dart';
import '../domain/models/propagation_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/propagation_widgets.dart';
import 'propagation_form.dart';

/// Tracks plant propagations, rooting timelines, success rates, and status
/// transitions.
///
/// When [plantId] is provided, propagations are scoped to that parent plant
/// and new entries default to it in the add form.
class PropagationScreen extends StatefulWidget {
  const PropagationScreen({super.key, this.plantId});

  final int? plantId;

  @override
  State<PropagationScreen> createState() => _PropagationScreenState();
}

class _PropagationScreenState extends State<PropagationScreen> {
  Stream<List<PropagationRecord>>? _stream;
  LeafLogController? _controller;
  int? _subscribedPlantId;
  PropagationStatus? _statusFilter;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller || _subscribedPlantId != widget.plantId) {
      _controller = controller;
      _subscribedPlantId = widget.plantId;
      _stream = controller.repository.watchPropagations(
        parentPlantId: widget.plantId,
      );
    }
  }

  Future<void> _openAddForm() async {
    await showPropagationForm(context, initialParentPlantId: widget.plantId);
  }

  Future<void> _openDetail(
    LeafLogController controller,
    PropagationRecord record,
  ) async {
    final parentName = record.parentPlantId != null
        ? controller.plantById(record.parentPlantId!)?.name
        : null;

    final shouldDelete = await showPropagationDetailSheet(
      context,
      propagation: record,
      parentPlantName: parentName,
    );
    if (shouldDelete == true && mounted) {
      await _deleteWithUndo(controller, record);
    }
  }

  Future<void> _deleteWithUndo(
    LeafLogController controller,
    PropagationRecord record,
  ) async {
    await controller.repository.deletePropagation(record.id);
    if (!mounted) return;

    final parentName = record.parentPlantId != null
        ? controller.plantById(record.parentPlantId!)?.name
        : null;
    final label = parentName != null
        ? 'Deleted propagation for $parentName'
        : 'Deleted ${record.method.label.toLowerCase()} propagation';

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(label),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              controller.repository.restorePropagation(record);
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

    return StreamBuilder<List<PropagationRecord>>(
      stream: _stream,
      builder: (context, snapshot) {
        final hasRecords =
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
                const Text('Propagation'),
                if (scopedPlant != null)
                  Text(
                    scopedPlant.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
              ],
            ),
          ),
          floatingActionButton: hasRecords
              ? FloatingActionButton.extended(
                  onPressed: _openAddForm,
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.plus,
                    size: 18,
                  ),
                  label: const Text('Add propagation'),
                )
              : null,
          body: _buildBody(
            context,
            controller: controller,
            snapshot: snapshot,
            scopedPlantName: scopedPlant?.name,
            now: now,
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required LeafLogController controller,
    required AsyncSnapshot<List<PropagationRecord>> snapshot,
    required String? scopedPlantName,
    required DateTime now,
  }) {
    if (snapshot.hasError) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.noResults,
        title: 'Could not load propagations',
        message: 'Something went wrong while reading propagation records.',
        actionLabel: 'Retry',
        actionIcon: PhosphorIconsRegular.arrowCounterClockwise,
        onAction: () {
          setState(() {
            _stream = controller.repository.watchPropagations(
              parentPlantId: widget.plantId,
            );
          });
        },
      );
    }

    if (snapshot.connectionState == ConnectionState.waiting &&
        !snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    final rawRecords = snapshot.data ?? const <PropagationRecord>[];
    if (rawRecords.isEmpty) {
      final message = scopedPlantName != null
          ? 'Track cuttings or divisions taken from $scopedPlantName through rooting and potting.'
          : 'Track cuttings, divisions, and air layerings from start to potting.';
      return LeafEmptyState(
        illustration: LeafIllustrationKind.emptyHistory,
        title: 'No propagations yet',
        message: message,
        actionLabel: 'Add propagation',
        onAction: _openAddForm,
      );
    }

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final summary = PropagationLogic.summarize(rawRecords, now: now);
    final sortedAll = PropagationLogic.sortPropagations(rawRecords, now: now);
    final filtered = _statusFilter == null
        ? sortedAll
        : sortedAll.where((r) => r.status == _statusFilter).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        LeafTheme.screenPadding,
        12,
        LeafTheme.screenPadding,
        104,
      ),
      children: [
        FadeSlideEntrance(
          child: _PropagationSummaryCard(summary: summary),
        ),
        const SizedBox(height: LeafTheme.cardGap),
        FadeSlideEntrance(
          delay: const Duration(milliseconds: 50),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilterChip(
                label: Text('All (${summary.totalCount})'),
                selected: _statusFilter == null,
                onSelected: (_) => setState(() => _statusFilter = null),
              ),
              for (final status in PropagationStatus.values)
                FilterChip(
                  label: Text(
                    '${status.label} (${summary.byStatus[status] ?? 0})',
                  ),
                  selected: _statusFilter == status,
                  onSelected: (_) => setState(() => _statusFilter = status),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (filtered.isEmpty)
          FadeSlideEntrance(
            child: Card(
              color: scheme.surfaceContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    PhosphorIcon(
                      _statusFilter == null
                          ? PhosphorIconsRegular.plant
                          : propagationStatusIcon(_statusFilter!),
                      size: 28,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _statusFilter == null
                          ? 'No propagations found.'
                          : 'No ${_statusFilter!.label.toLowerCase()} propagations.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          for (var i = 0; i < filtered.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            FadeSlideEntrance(
              delay: Duration(milliseconds: 70 + math.min(i, 6) * 35),
              child: PropagationTile(
                propagation: filtered[i],
                now: now,
                parentPlantName: filtered[i].parentPlantId != null
                    ? controller.plantById(filtered[i].parentPlantId!)?.name
                    : null,
                onTap: () => _openDetail(controller, filtered[i]),
                onDelete: () => _deleteWithUndo(controller, filtered[i]),
              ),
            ),
          ],
      ],
    );
  }
}

class _PropagationSummaryCard extends StatelessWidget {
  const _PropagationSummaryCard({required this.summary});

  final PropagationSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final rate = summary.successRate;
    final ratePercent = rate == null ? null : (rate * 100).round();
    final avgRoot = summary.averageDaysToRoot;

    return Card(
      color: scheme.primaryContainer.withValues(alpha: 0.48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Semantics(
                  label: ratePercent == null
                      ? 'Success rate not available yet'
                      : 'Success rate $ratePercent percent',
                  child: AnimatedProgressRing(
                    progress: rate ?? 0.0,
                    size: 76,
                    strokeWidth: 7,
                    trackColor: scheme.surface.withValues(alpha: 0.72),
                    startColor: LeafColors.sage,
                    endColor: LeafColors.secondary,
                    child: ratePercent == null
                        ? Text(
                            '—',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: scheme.onPrimaryContainer,
                            ),
                          )
                        : AnimatedCounter(
                            value: ratePercent,
                            suffix: '%',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: scheme.onPrimaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Success rate',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onPrimaryContainer
                              .withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        ratePercent == null
                            ? 'Waiting for first rooted or failed outcome'
                            : '${summary.rootedCount + summary.pottedCount} rooted of ${summary.rootedCount + summary.pottedCount + summary.failedCount} decided',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      if (avgRoot != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Avg time to root: ${avgRoot.round()} ${avgRoot.round() == 1 ? 'day' : 'days'}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onPrimaryContainer
                                .withValues(alpha: 0.82),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Divider(color: scheme.onPrimaryContainer.withValues(alpha: 0.14)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _SummaryMetric(
                    label: 'Active',
                    value: summary.activeCount,
                  ),
                ),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Rooted',
                    value: summary.rootedCount,
                  ),
                ),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Potted',
                    value: summary.pottedCount,
                  ),
                ),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Failed',
                    value: summary.failedCount,
                    emphasizeError: summary.failedCount > 0,
                  ),
                ),
              ],
            ),
            if (summary.overdueCount > 0) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: scheme.errorContainer.withValues(alpha: 0.82),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    PhosphorIcon(
                      PhosphorIconsFill.warningCircle,
                      size: 16,
                      color: scheme.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        summary.overdueCount == 1
                            ? '1 active propagation is past its expected rooting window.'
                            : '${summary.overdueCount} active propagations are past their expected rooting window.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onErrorContainer,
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
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    this.emphasizeError = false,
  });

  final String label;
  final int value;
  final bool emphasizeError;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final valueColor =
        emphasizeError ? scheme.error : scheme.onPrimaryContainer;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelSmall?.copyWith(
            color: scheme.onPrimaryContainer.withValues(alpha: 0.78),
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 2),
        AnimatedCounter(
          value: value,
          style: theme.textTheme.titleMedium?.copyWith(
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
