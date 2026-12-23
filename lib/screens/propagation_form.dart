import 'package:material_ui/material_ui.dart';

import '../data/propagation_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/propagation_logic.dart';
import '../domain/models/propagation_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/propagation_widgets.dart';

/// Opens the modal bottom sheet for starting a new propagation entry.
///
/// The parent plant is optional; pass [initialParentPlantId] to preselect one.
/// Returns the newly inserted row ID, or `null` when dismissed.
Future<int?> showPropagationForm(
  BuildContext context, {
  int? initialParentPlantId,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _PropagationFormSheet(
      initialParentPlantId: initialParentPlantId,
    ),
  );
}

/// Opens the detail modal bottom sheet for an existing [propagation], allowing
/// the user to inspect timing, advance lifecycle status, or delete it.
///
/// Returns `true` if the user chose to delete the propagation from the sheet.
Future<bool?> showPropagationDetailSheet(
  BuildContext context, {
  required PropagationRecord propagation,
  String? parentPlantName,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _PropagationDetailSheet(
      initialPropagation: propagation,
      initialParentPlantName: parentPlantName,
    ),
  );
}

class _PropagationFormSheet extends StatefulWidget {
  const _PropagationFormSheet({this.initialParentPlantId});

  final int? initialParentPlantId;

  @override
  State<_PropagationFormSheet> createState() => _PropagationFormSheetState();
}

class _PropagationFormSheetState extends State<_PropagationFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();

  int? _selectedParentPlantId;
  PropagationMethod _method = PropagationMethod.water;
  PropagationStatus _status = PropagationStatus.started;
  DateTime? _startedAt;
  bool _initialized = false;
  bool _saving = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final controller = LeafLogScope.of(context);
    _startedAt = controller.now;

    final plants = controller.plants;
    if (widget.initialParentPlantId != null &&
        plants.any((p) => p.id == widget.initialParentPlantId)) {
      _selectedParentPlantId = widget.initialParentPlantId;
    } else {
      _selectedParentPlantId = null;
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(LeafLogController controller) async {
    final current = _startedAt ?? controller.now;
    final lastDate = controller.now;
    final initialDate = current.isAfter(lastDate) ? lastDate : current;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2015),
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(() => _startedAt = picked);
    }
  }

  Future<void> _save(LeafLogController controller) async {
    if (_saving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final started = _startedAt ?? controller.now;
      final id = await controller.repository.addPropagation(
        parentPlantId: _selectedParentPlantId,
        method: _method,
        startedAt: started,
        status: _status,
        note: _noteController.text,
      );
      if (mounted) {
        Navigator.of(context).pop(id);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not save this propagation. Please try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final plants = controller.plants;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final chosenDate = _startedAt ?? controller.now;
    final validParentId = (_selectedParentPlantId != null &&
            plants.any((p) => p.id == _selectedParentPlantId))
        ? _selectedParentPlantId
        : null;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        LeafTheme.screenPadding,
        4,
        LeafTheme.screenPadding,
        bottomInset + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeSlideEntrance(
              child: Text(
                'Add propagation',
                style: theme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 16),
            if (plants.isNotEmpty) ...[
              FadeSlideEntrance(
                delay: const Duration(milliseconds: 30),
                child: DropdownButtonFormField<int?>(
                  initialValue: validParentId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Parent plant (optional)',
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text(
                        'None (standalone cutting)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    for (final plant in plants)
                      DropdownMenuItem<int?>(
                        value: plant.id,
                        child: Text(
                          plant.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedParentPlantId = value;
                      _error = null;
                    });
                  },
                ),
              ),
              const SizedBox(height: 14),
            ],
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 55),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Method', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final method in PropagationMethod.values)
                        ChoiceChip(
                          avatar: PhosphorIcon(
                            propagationMethodIcon(method),
                            size: 16,
                            color: _method == method
                                ? scheme.onPrimaryContainer
                                : scheme.onSurfaceVariant,
                          ),
                          label: Text(method.label),
                          selected: _method == method,
                          onSelected: (_) => setState(() => _method = method),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Typical rooting window: ~${PropagationLogic.expectedRootingDays(_method)} days',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Initial status', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final status in const [
                        PropagationStatus.started,
                        PropagationStatus.rooting,
                        PropagationStatus.rooted,
                        PropagationStatus.potted,
                      ])
                        ChoiceChip(
                          label: Text(status.label),
                          selected: _status == status,
                          onSelected: (_) => setState(() => _status = status),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 105),
              child: TextFormField(
                controller: _noteController,
                minLines: 2,
                maxLines: 4,
                maxLength: 300,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  hintText: 'Node count, jar placement, medium mix…',
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value != null && value.trim().length > 300) {
                    return 'Keep notes under 300 characters.';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 8),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 125),
              child: OutlinedButton.icon(
                onPressed: () => _pickDate(controller),
                icon: const PhosphorIcon(
                  PhosphorIconsRegular.calendarBlank,
                  size: 16,
                ),
                label: Text(
                  'Started ${LeafDateUtils.formatShortDate(chosenDate, now: controller.now)}',
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  PhosphorIcon(
                    PhosphorIconsFill.warningCircle,
                    size: 16,
                    color: scheme.error,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _error!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 145),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _saving ? null : () => _save(controller),
                  child: Text(_saving ? 'Saving…' : 'Save propagation'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PropagationDetailSheet extends StatefulWidget {
  const _PropagationDetailSheet({
    required this.initialPropagation,
    this.initialParentPlantName,
  });

  final PropagationRecord initialPropagation;
  final String? initialParentPlantName;

  @override
  State<_PropagationDetailSheet> createState() =>
      _PropagationDetailSheetState();
}

class _PropagationDetailSheetState extends State<_PropagationDetailSheet> {
  Stream<List<PropagationRecord>>? _stream;
  LeafLogController? _controller;
  bool _updating = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller) {
      _controller = controller;
      _stream = controller.repository.watchPropagations();
    }
  }

  Future<void> _setStatus(
    LeafLogController controller,
    PropagationRecord record,
    PropagationStatus nextStatus,
  ) async {
    if (_updating || record.status == nextStatus) return;
    setState(() {
      _updating = true;
      _error = null;
    });
    try {
      await controller.repository.updatePropagationStatus(
        record.id,
        nextStatus,
      );
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Could not update status. Please try again.';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _updating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final now = controller.now;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return StreamBuilder<List<PropagationRecord>>(
      stream: _stream,
      builder: (context, snapshot) {
        final records = snapshot.data;
        final current = records == null
            ? widget.initialPropagation
            : records.firstWhere(
                (r) => r.id == widget.initialPropagation.id,
                orElse: () => widget.initialPropagation,
              );

        final resolvedParentName = current.parentPlantId != null
            ? (controller.plantById(current.parentPlantId!)?.name ??
                widget.initialParentPlantName)
            : null;
        final title = (resolvedParentName != null &&
                resolvedParentName.trim().isNotEmpty)
            ? resolvedParentName.trim()
            : 'Standalone ${current.method.label.toLowerCase()}';

        final elapsed = PropagationLogic.daysSinceStart(current, now: now);
        final expected = PropagationLogic.expectedRootingDays(current.method);
        final overdue = PropagationLogic.isOverdueToRoot(current, now: now);
        final milestone = PropagationLogic.nextMilestone(current, now: now);
        final nextStep = current.status.nextStep;

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            LeafTheme.screenPadding,
            4,
            LeafTheme.screenPadding,
            bottomInset + 28,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            PropagationMethodChip(method: current.method),
                            PropagationStatusChip(status: current.status),
                            if (overdue)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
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
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                        color: scheme.onErrorContainer,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Delete propagation',
                    onPressed: () => Navigator.of(context).pop(true),
                    icon: PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      size: 20,
                      color: scheme.error,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              PropagationStatusStepper(status: current.status),
              const SizedBox(height: 18),
              Card(
                color: scheme.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: scheme.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      _DetailMetricRow(
                        label: 'Started',
                        value: LeafDateUtils.formatShortDate(
                          current.startedAt,
                          now: now,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _DetailMetricRow(
                        label: 'Days elapsed',
                        value: elapsed == 1 ? '1 day' : '$elapsed days',
                      ),
                      const SizedBox(height: 8),
                      _DetailMetricRow(
                        label: 'Expected rooting',
                        value: '~$expected days',
                      ),
                      if (current.rootedAt != null) ...[
                        const SizedBox(height: 8),
                        _DetailMetricRow(
                          label: 'Rooted on',
                          value: LeafDateUtils.formatShortDate(
                            current.rootedAt!,
                            now: now,
                          ),
                        ),
                      ],
                      if (current.pottedAt != null) ...[
                        const SizedBox(height: 8),
                        _DetailMetricRow(
                          label: 'Potted on',
                          value: LeafDateUtils.formatShortDate(
                            current.pottedAt!,
                            now: now,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: overdue
                      ? scheme.errorContainer.withValues(alpha: 0.72)
                      : scheme.primaryContainer.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    PhosphorIcon(
                      overdue
                          ? PhosphorIconsFill.warningCircle
                          : PhosphorIconsRegular.clock,
                      size: 18,
                      color: overdue
                          ? scheme.error
                          : scheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        milestone,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: overdue
                              ? scheme.onErrorContainer
                              : scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (current.note != null && current.note!.trim().isNotEmpty) ...[
                const SizedBox(height: 14),
                Text('Note', style: theme.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  current.note!.trim(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    PhosphorIcon(
                      PhosphorIconsFill.warningCircle,
                      size: 16,
                      color: scheme.error,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _error!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (nextStep != null) ...[
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _updating
                        ? null
                        : () => _setStatus(controller, current, nextStep),
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.arrowRight,
                      size: 18,
                    ),
                    label: Text(
                      'Mark as ${nextStep.label.toLowerCase()}',
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Text('Update status', style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final status in PropagationStatus.values)
                    ChoiceChip(
                      label: Text(status.label),
                      selected: current.status == status,
                      onSelected: _updating
                          ? null
                          : (_) => _setStatus(controller, current, status),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DetailMetricRow extends StatelessWidget {
  const _DetailMetricRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: theme.textTheme.titleSmall?.copyWith(
              color: scheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
