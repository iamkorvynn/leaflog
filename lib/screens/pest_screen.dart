import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/pest_repository.dart';
import '../domain/logic/pest_logic.dart';
import '../domain/models/pest_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/pest_widgets.dart';
import '../widgets/phosphor_shim.dart';
import 'pest_form.dart';

enum _PestFilter {
  all,
  open,
  resolved;

  String get label {
    switch (this) {
      case _PestFilter.all:
        return 'All';
      case _PestFilter.open:
        return 'Open';
      case _PestFilter.resolved:
        return 'Resolved';
    }
  }
}

/// Tracks pest and disease incidents alongside treatment logs and recovery.
///
/// When [plantId] is provided, incidents are scoped to that plant and new
/// incidents default to it in the logging form.
class PestScreen extends StatefulWidget {
  const PestScreen({super.key, this.plantId});

  final int? plantId;

  @override
  State<PestScreen> createState() => _PestScreenState();
}

class _PestScreenState extends State<PestScreen> {
  Stream<List<PestIncidentRecord>>? _incidentsStream;
  Stream<List<PestTreatmentRecord>>? _treatmentsStream;
  LeafLogController? _controller;
  int? _subscribedPlantId;
  _PestFilter _filter = _PestFilter.all;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller || _subscribedPlantId != widget.plantId) {
      _controller = controller;
      _subscribedPlantId = widget.plantId;
      _incidentsStream = controller.repository.watchPestIncidents(
        plantId: widget.plantId,
      );
      _treatmentsStream = controller.repository.watchAllTreatments();
    }
  }

  Future<void> _openAddForm() async {
    await showPestIncidentForm(context, initialPlantId: widget.plantId);
  }

  Future<void> _openDetail(
    LeafLogController controller,
    PestIncidentRecord incident,
    List<PestTreatmentRecord> allTreatments,
  ) async {
    final plantName = widget.plantId == null
        ? controller.plantById(incident.plantId)?.name
        : controller.plantById(widget.plantId!)?.name;

    final shouldDelete = await showPestIncidentDetailSheet(
      context,
      incident: incident,
      plantName: plantName,
    );
    if (shouldDelete == true && mounted) {
      await _deleteWithUndo(controller, incident, allTreatments);
    }
  }

  Future<void> _deleteWithUndo(
    LeafLogController controller,
    PestIncidentRecord incident,
    List<PestTreatmentRecord> allTreatments,
  ) async {
    final backupTreatments = PestLogic.treatmentsForIncident(
      allTreatments,
      incident.id,
    );
    await controller.repository.deletePestIncident(incident.id);
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted ${incident.pestName}'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              controller.repository.restorePestIncident(
                incident: incident,
                treatments: backupTreatments,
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

    return StreamBuilder<List<PestIncidentRecord>>(
      stream: _incidentsStream,
      builder: (context, incidentSnapshot) {
        return StreamBuilder<List<PestTreatmentRecord>>(
          stream: _treatmentsStream,
          builder: (context, treatmentSnapshot) {
            final hasIncidents = incidentSnapshot.hasData &&
                (incidentSnapshot.data?.isNotEmpty ?? false);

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
                    const Text('Pests & disease'),
                    if (scopedPlant != null)
                      Text(
                        scopedPlant.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                  ],
                ),
              ),
              floatingActionButton: hasIncidents
                  ? FloatingActionButton.extended(
                      onPressed: _openAddForm,
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.plus,
                        size: 18,
                      ),
                      label: const Text('Log incident'),
                    )
                  : null,
              body: _buildBody(
                context,
                controller: controller,
                incidentSnapshot: incidentSnapshot,
                allTreatments:
                    treatmentSnapshot.data ?? const <PestTreatmentRecord>[],
                scopedPlantName: scopedPlant?.name,
                now: now,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context, {
    required LeafLogController controller,
    required AsyncSnapshot<List<PestIncidentRecord>> incidentSnapshot,
    required List<PestTreatmentRecord> allTreatments,
    required String? scopedPlantName,
    required DateTime now,
  }) {
    if (incidentSnapshot.hasError) {
      return LeafEmptyState(
        illustration: LeafIllustrationKind.noResults,
        title: 'Could not load incidents',
        message: 'Something went wrong while reading pest & disease records.',
        actionLabel: 'Retry',
        actionIcon: PhosphorIconsRegular.arrowCounterClockwise,
        onAction: () {
          setState(() {
            _incidentsStream = controller.repository.watchPestIncidents(
              plantId: widget.plantId,
            );
            _treatmentsStream = controller.repository.watchAllTreatments();
          });
        },
      );
    }

    if (incidentSnapshot.connectionState == ConnectionState.waiting &&
        !incidentSnapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    final rawIncidents = incidentSnapshot.data ?? const <PestIncidentRecord>[];
    if (rawIncidents.isEmpty) {
      final message = scopedPlantName != null
          ? 'Log pests or disease signs for $scopedPlantName to track treatments and recovery.'
          : 'Log pest or disease sightings to track treatments, severity, and recovery.';
      return LeafEmptyState(
        illustration: LeafIllustrationKind.emptyHistory,
        title: 'No incidents logged yet',
        message: message,
        actionLabel: 'Log incident',
        onAction: _openAddForm,
      );
    }

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final summary = PestLogic.summarizeIncidents(rawIncidents, now: now);
    final sortedAll = PestLogic.sortIncidents(rawIncidents);
    final overdueCount = sortedAll
        .where(
          (i) => PestLogic.isOverdueForTreatment(i, allTreatments, now: now),
        )
        .length;

    final filtered = sortedAll.where((incident) {
      switch (_filter) {
        case _PestFilter.all:
          return true;
        case _PestFilter.open:
          return incident.status.isOpen;
        case _PestFilter.resolved:
          return incident.status.isResolved;
      }
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        LeafTheme.screenPadding,
        12,
        LeafTheme.screenPadding,
        104,
      ),
      children: [
        FadeSlideEntrance(
          child: _PestSummaryCard(
            summary: summary,
            overdueCount: overdueCount,
          ),
        ),
        const SizedBox(height: LeafTheme.cardGap),
        FadeSlideEntrance(
          delay: const Duration(milliseconds: 50),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in _PestFilter.values)
                FilterChip(
                  label: Text(_filterLabel(f, summary)),
                  selected: _filter == f,
                  onSelected: (_) => setState(() => _filter = f),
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
                      _filter == _PestFilter.open
                          ? PhosphorIconsFill.checkCircle
                          : PhosphorIconsRegular.clock,
                      size: 28,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _filter == _PestFilter.open
                          ? 'No open incidents right now.'
                          : 'No resolved incidents yet.',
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
              child: PestIncidentTile(
                incident: filtered[i],
                treatments: allTreatments,
                now: now,
                plantName: widget.plantId == null
                    ? controller.plantById(filtered[i].plantId)?.name
                    : null,
                onTap: () => _openDetail(
                  controller,
                  filtered[i],
                  allTreatments,
                ),
                onDelete: () => _deleteWithUndo(
                  controller,
                  filtered[i],
                  allTreatments,
                ),
              ),
            ),
          ],
      ],
    );
  }

  String _filterLabel(_PestFilter filter, PestSummary summary) {
    switch (filter) {
      case _PestFilter.all:
        return '${filter.label} (${summary.totalCount})';
      case _PestFilter.open:
        return '${filter.label} (${summary.openCount})';
      case _PestFilter.resolved:
        return '${filter.label} (${summary.resolvedCount})';
    }
  }
}

class _PestSummaryCard extends StatelessWidget {
  const _PestSummaryCard({
    required this.summary,
    required this.overdueCount,
  });

  final PestSummary summary;
  final int overdueCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final avgRes = summary.averageResolutionDays;
    final activeSeverityEntries = PestSeverity.values
        .where((s) => (summary.bySeverity[s] ?? 0) > 0)
        .toList();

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
                Expanded(
                  child: _SummaryMetric(
                    label: 'Open',
                    value: summary.openCount,
                  ),
                ),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Resolved',
                    value: summary.resolvedCount,
                  ),
                ),
                Expanded(
                  child: _SummaryMetric(
                    label: 'Overdue',
                    value: overdueCount,
                    emphasizeError: overdueCount > 0,
                  ),
                ),
                Expanded(
                  child: avgRes == null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Avg fix',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: scheme.onPrimaryContainer
                                    .withValues(alpha: 0.78),
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '—',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                          ],
                        )
                      : _SummaryMetric(
                          label: 'Avg fix',
                          value: avgRes.round(),
                          suffix: 'd',
                        ),
                ),
              ],
            ),
            if (activeSeverityEntries.isNotEmpty) ...[
              const SizedBox(height: 12),
              Divider(color: scheme.onPrimaryContainer.withValues(alpha: 0.14)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final severity in activeSeverityEntries)
                    Builder(
                      builder: (context) {
                        final count = summary.bySeverity[severity] ?? 0;
                        final colors = pestSeverityColors(severity, scheme);
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: colors.background,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${severity.label}: $count',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.foreground,
                              letterSpacing: 0.1,
                            ),
                          ),
                        );
                      },
                    ),
                ],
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
    this.suffix = '',
    this.emphasizeError = false,
  });

  final String label;
  final int value;
  final String suffix;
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
          suffix: suffix,
          style: theme.textTheme.titleMedium?.copyWith(
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
