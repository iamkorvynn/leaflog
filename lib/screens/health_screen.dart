import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/health_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/health_logic.dart';
import '../domain/models/health_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/health_widgets.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'health_form.dart';

/// Displays recorded plant health scores, trend sparkline, and history list.
///
/// When [plantId] is provided, snapshots are filtered to that plant and new
/// snapshots default to it in the recording form.
class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key, this.plantId});

  final int? plantId;

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  Stream<List<HealthSnapshotRecord>>? _stream;
  LeafLogController? _controller;
  int? _subscribedPlantId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller || _subscribedPlantId != widget.plantId) {
      _controller = controller;
      _subscribedPlantId = widget.plantId;
      _stream = controller.repository.watchHealthSnapshots(
        plantId: widget.plantId,
      );
    }
  }

  Future<void> _openForm() async {
    await showHealthSnapshotForm(context, initialPlantId: widget.plantId);
  }

  Future<void> _deleteWithUndo(
    LeafLogController controller,
    HealthSnapshotRecord item,
  ) async {
    await controller.repository.deleteHealthSnapshot(item.id);
    if (!mounted) return;

    final plantName = controller.plantById(item.plantId)?.name;
    final label = plantName != null
        ? 'Deleted snapshot for $plantName'
        : 'Deleted health snapshot';

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(label),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              controller.repository.addHealthSnapshot(
                plantId: item.plantId,
                recordedAt: item.recordedAt,
                scorePercent: item.scorePercent,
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

    return StreamBuilder<List<HealthSnapshotRecord>>(
      stream: _stream,
      builder: (context, snapshot) {
        final hasSnapshots =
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
                const Text('Health history'),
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
          floatingActionButton: hasSnapshots
              ? FloatingActionButton.extended(
                  onPressed: _openForm,
                  icon: const PhosphorIcon(PhosphorIconsRegular.plus, size: 18),
                  label: const Text('Record snapshot'),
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
    required AsyncSnapshot<List<HealthSnapshotRecord>> snapshot,
    required String? scopedPlantName,
    required DateTime now,
  }) {
    if (snapshot.hasError) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.noResults,
        title: 'Could not load health history',
        message: 'Something went wrong while reading saved snapshots.',
        actionLabel: 'Retry',
        actionIcon: PhosphorIconsRegular.arrowCounterClockwise,
        onAction: () {
          setState(() {
            _stream = controller.repository.watchHealthSnapshots(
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

    final snapshots = snapshot.data ?? const <HealthSnapshotRecord>[];
    if (snapshots.isEmpty) {
      final message = scopedPlantName != null
          ? 'Record a score for $scopedPlantName to track how it responds over time.'
          : 'Record plant health scores to watch trends and recovery over time.';
      return LeafEmptyState(
        illustration: LeafIllustrationKind.emptyHistory,
        title: 'No health snapshots yet',
        message: message,
        actionLabel: 'Record snapshot',
        onAction: _openForm,
      );
    }

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final summary = HealthLogic.summarize(snapshots, now: now);
    final latest = summary.latest!;
    final latestScore = HealthLogic.clampScore(latest.scorePercent);
    final grade = summary.grade!;
    final movingAvg = HealthLogic.movingAverage(snapshots, window: 3);
    final chronological = HealthLogic.sortChronological(snapshots);
    final newestFirst = HealthLogic.sortNewestFirst(snapshots);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        LeafTheme.screenPadding,
        12,
        LeafTheme.screenPadding,
        104,
      ),
      children: [
        FadeSlideEntrance(
          child: _SummaryHeaderCard(
            latestScore: latestScore,
            grade: grade,
            summary: summary,
            scopedPlantName: scopedPlantName,
          ),
        ),
        const SizedBox(height: LeafTheme.cardGap),
        FadeSlideEntrance(
          delay: const Duration(milliseconds: 50),
          child: Card(
            color: scheme.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Score trend',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      if (movingAvg != null && snapshots.length >= 2)
                        Text(
                          '3-pt avg ${movingAvg.round()}%',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  HealthSparkline(snapshots: snapshots, height: 120),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LeafDateUtils.formatShortDate(
                          chronological.first.recordedAt,
                          now: now,
                        ),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          letterSpacing: 0.2,
                        ),
                      ),
                      if (chronological.length > 1)
                        Text(
                          LeafDateUtils.formatShortDate(
                            chronological.last.recordedAt,
                            now: now,
                          ),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            letterSpacing: 0.2,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: LeafTheme.sectionGap),
        FadeSlideEntrance(
          delay: const Duration(milliseconds: 90),
          child: Row(
            children: [
              Text('Snapshots', style: theme.textTheme.titleLarge),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: AnimatedCounter(
                  value: newestFirst.length,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < newestFirst.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          FadeSlideEntrance(
            delay: Duration(milliseconds: 110 + math.min(i, 6) * 35),
            child: HealthSnapshotTile(
              snapshot: newestFirst[i],
              now: now,
              plantName: widget.plantId == null
                  ? controller.plantById(newestFirst[i].plantId)?.name
                  : null,
              onDelete: () => _deleteWithUndo(controller, newestFirst[i]),
            ),
          ),
        ],
      ],
    );
  }
}

class _SummaryHeaderCard extends StatelessWidget {
  const _SummaryHeaderCard({
    required this.latestScore,
    required this.grade,
    required this.summary,
    required this.scopedPlantName,
  });

  final int latestScore;
  final HealthGrade grade;
  final HealthSummary summary;
  final String? scopedPlantName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = healthGradeColors(grade, scheme);
    final trend = summary.trend;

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
                  label: 'Latest health score $latestScore percent',
                  child: AnimatedProgressRing(
                    progress: latestScore / 100.0,
                    size: 82,
                    strokeWidth: 8,
                    trackColor: scheme.surface.withValues(alpha: 0.72),
                    startColor: colors.ringStart,
                    endColor: colors.ringEnd,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedCounter(
                          value: latestScore,
                          suffix: '%',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Latest',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontSize: 9,
                            color: scheme.onPrimaryContainer
                                .withValues(alpha: 0.8),
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          HealthGradeChip(grade: grade),
                          if (trend != null) _TrendBadge(trend: trend),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        grade.description,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      if (scopedPlantName == null && summary.count > 1) ...[
                        const SizedBox(height: 2),
                        Text(
                          'Across recorded garden snapshots',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onPrimaryContainer
                                .withValues(alpha: 0.78),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Divider(color: scheme.onPrimaryContainer.withValues(alpha: 0.14)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _MiniMetric(
                    label: 'Average',
                    value: summary.averageScore?.round() ?? 0,
                    suffix: '%',
                  ),
                ),
                Expanded(
                  child: _MiniMetric(
                    label: 'Best',
                    value: summary.bestScore ?? 0,
                    suffix: '%',
                  ),
                ),
                Expanded(
                  child: _MiniMetric(
                    label: 'Lowest',
                    value: summary.worstScore ?? 0,
                    suffix: '%',
                  ),
                ),
                Expanded(
                  child: _MiniMetric(
                    label: 'Count',
                    value: summary.count,
                  ),
                ),
              ],
            ),
            if (summary.needsSnapshot && summary.daysSinceLastSnapshot != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    PhosphorIcon(
                      PhosphorIconsRegular.clock,
                      size: 16,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${summary.daysSinceLastSnapshot} days since last snapshot — consider logging a fresh check-in.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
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

class _TrendBadge extends StatelessWidget {
  const _TrendBadge({required this.trend});

  final HealthTrend trend;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final double rotation;
    final Color fg;
    final Color bg;
    final String label;

    switch (trend.direction) {
      case HealthTrendDirection.up:
        rotation = -math.pi / 2;
        fg = scheme.onSecondaryContainer;
        bg = scheme.secondaryContainer;
        label = '+${trend.delta} pts';
      case HealthTrendDirection.down:
        rotation = math.pi / 2;
        fg = scheme.onErrorContainer;
        bg = scheme.errorContainer;
        label = '${trend.delta} pts';
      case HealthTrendDirection.flat:
        rotation = 0;
        fg = scheme.onSurfaceVariant;
        bg = scheme.surface.withValues(alpha: 0.8);
        label = trend.delta == 0
            ? 'Steady'
            : '${trend.delta > 0 ? '+' : ''}${trend.delta} pts';
    }

    return Semantics(
      label: 'Trend ${trend.direction.label}: $label compared to previous snapshot',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trend.direction == HealthTrendDirection.flat)
              PhosphorIcon(PhosphorIconsRegular.minus, size: 12, color: fg)
            else
              Transform.rotate(
                angle: rotation,
                child: PhosphorIcon(
                  PhosphorIconsRegular.caretRight,
                  size: 12,
                  color: fg,
                ),
              ),
            const SizedBox(width: 4),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: fg,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({
    required this.label,
    required this.value,
    this.suffix = '',
  });

  final String label;
  final int value;
  final String suffix;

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
            color: scheme.onPrimaryContainer.withValues(alpha: 0.78),
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 2),
        AnimatedCounter(
          value: value,
          suffix: suffix,
          style: theme.textTheme.titleMedium?.copyWith(
            color: scheme.onPrimaryContainer,
          ),
        ),
      ],
    );
  }
}
