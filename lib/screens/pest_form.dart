import 'package:material_ui/material_ui.dart';

import '../data/pest_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/pest_logic.dart';
import '../domain/models/pest_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/pest_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Opens the modal bottom sheet for logging a new pest or disease incident.
///
/// Returns the newly inserted incident ID, or `null` when dismissed.
Future<int?> showPestIncidentForm(
  BuildContext context, {
  int? initialPlantId,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _PestIncidentFormSheet(initialPlantId: initialPlantId),
  );
}

/// Opens the detail modal bottom sheet for an existing [incident], showing its
/// status controls, recovery progress, treatment log, and inline treatment form.
///
/// Returns `true` if the user chose to delete the incident from the sheet.
Future<bool?> showPestIncidentDetailSheet(
  BuildContext context, {
  required PestIncidentRecord incident,
  String? plantName,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _PestIncidentDetailSheet(
      initialIncident: incident,
      plantName: plantName,
    ),
  );
}

class _PestIncidentFormSheet extends StatefulWidget {
  const _PestIncidentFormSheet({this.initialPlantId});

  final int? initialPlantId;

  @override
  State<_PestIncidentFormSheet> createState() => _PestIncidentFormSheetState();
}

class _PestIncidentFormSheetState extends State<_PestIncidentFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _pestNameController = TextEditingController();
  final _noteController = TextEditingController();

  int? _selectedPlantId;
  PestSeverity _severity = PestSeverity.moderate;
  PestStatus _status = PestStatus.active;
  DateTime? _detectedAt;
  bool _initialized = false;
  bool _saving = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final controller = LeafLogScope.of(context);
    final plants = controller.plants;
    _detectedAt = controller.now;

    if (plants.isNotEmpty) {
      final hasInitial = widget.initialPlantId != null &&
          plants.any((p) => p.id == widget.initialPlantId);
      _selectedPlantId = hasInitial ? widget.initialPlantId : plants.first.id;
    }
  }

  @override
  void dispose() {
    _pestNameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(LeafLogController controller) async {
    final current = _detectedAt ?? controller.now;
    final lastDate = controller.now;
    final initialDate = current.isAfter(lastDate) ? lastDate : current;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2015),
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(() => _detectedAt = picked);
    }
  }

  Future<void> _save(LeafLogController controller) async {
    if (_saving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final plantId = _selectedPlantId;
    if (plantId == null) {
      setState(() => _error = 'Choose a plant before saving.');
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final detected = _detectedAt ?? controller.now;
      final id = await controller.repository.addPestIncident(
        plantId: plantId,
        detectedAt: detected,
        pestName: _pestNameController.text,
        severity: _severity,
        status: _status,
        note: _noteController.text,
        resolvedAt: _status.isResolved ? controller.now : null,
      );
      if (mounted) {
        Navigator.of(context).pop(id);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not save this incident. Please try again.';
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

    if (plants.isEmpty) {
      return Padding(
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
            Text('Log incident', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LeafColors.sage.withValues(alpha: 0.28),
                  ),
                  child: Center(
                    child: LeafIcons.duotone(
                      PhosphorIconsDuotone.leaf,
                      size: 22,
                      primaryColor: scheme.primary,
                      secondaryColor: LeafColors.sage,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Add a plant first to track a pest or disease incident.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      );
    }

    final validPlantId = plants.any((p) => p.id == _selectedPlantId)
        ? _selectedPlantId
        : plants.first.id;
    final chosenDate = _detectedAt ?? controller.now;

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
              child: Text('Log incident', style: theme.textTheme.headlineSmall),
            ),
            const SizedBox(height: 16),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 30),
              child: DropdownButtonFormField<int>(
                initialValue: validPlantId,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Plant',
                ),
                items: [
                  for (final plant in plants)
                    DropdownMenuItem<int>(
                      value: plant.id,
                      child: Text(
                        plant.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                validator: (value) => value == null ? 'Select a plant.' : null,
                onChanged: (value) {
                  setState(() {
                    _selectedPlantId = value;
                    _error = null;
                  });
                },
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 55),
              child: TextFormField(
                controller: _pestNameController,
                textInputAction: TextInputAction.next,
                maxLength: 80,
                decoration: const InputDecoration(
                  labelText: 'Pest or disease name',
                  hintText: 'Fungus gnats, powdery mildew, spider mites…',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a pest or disease name.';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 8),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Severity', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final sev in PestSeverity.values)
                        ChoiceChip(
                          label: Text(sev.label),
                          selected: _severity == sev,
                          onSelected: (_) => setState(() => _severity = sev),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 105),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Status', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final st in PestStatus.values)
                        ChoiceChip(
                          label: Text(st.label),
                          selected: _status == st,
                          onSelected: (_) => setState(() => _status = st),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 130),
              child: TextField(
                controller: _noteController,
                minLines: 2,
                maxLines: 4,
                maxLength: 300,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  hintText: 'Where spotted, leaf damage, isolation plan…',
                  alignLabelWithHint: true,
                ),
              ),
            ),
            const SizedBox(height: 8),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 150),
              child: OutlinedButton.icon(
                onPressed: () => _pickDate(controller),
                icon: const PhosphorIcon(
                  PhosphorIconsRegular.calendarBlank,
                  size: 16,
                ),
                label: Text(
                  'Detected ${LeafDateUtils.formatShortDate(chosenDate, now: controller.now)}',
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
              delay: const Duration(milliseconds: 170),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _saving ? null : () => _save(controller),
                  child: Text(_saving ? 'Saving…' : 'Save incident'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PestIncidentDetailSheet extends StatefulWidget {
  const _PestIncidentDetailSheet({
    required this.initialIncident,
    this.plantName,
  });

  final PestIncidentRecord initialIncident;
  final String? plantName;

  @override
  State<_PestIncidentDetailSheet> createState() =>
      _PestIncidentDetailSheetState();
}

class _PestIncidentDetailSheetState extends State<_PestIncidentDetailSheet> {
  final _treatmentFormKey = GlobalKey<FormState>();
  final _treatmentController = TextEditingController();
  final _treatmentNoteController = TextEditingController();

  Stream<List<PestIncidentRecord>>? _incidentsStream;
  Stream<List<PestTreatmentRecord>>? _treatmentsStream;
  LeafLogController? _controller;
  bool _showTreatmentForm = false;
  DateTime? _treatedAt;
  bool _savingTreatment = false;
  bool _updatingStatus = false;
  String? _formError;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = LeafLogScope.of(context);
    if (_controller != controller) {
      _controller = controller;
      _treatedAt ??= controller.now;
      _incidentsStream = controller.repository.watchPestIncidents(
        plantId: widget.initialIncident.plantId,
      );
      _treatmentsStream = controller.repository.watchTreatments(
        widget.initialIncident.id,
      );
    }
  }

  @override
  void dispose() {
    _treatmentController.dispose();
    _treatmentNoteController.dispose();
    super.dispose();
  }

  Future<void> _updateStatus(
    LeafLogController controller,
    PestIncidentRecord incident,
    PestStatus nextStatus,
  ) async {
    if (_updatingStatus || incident.status == nextStatus) return;
    setState(() => _updatingStatus = true);
    try {
      await controller.repository.updatePestIncidentStatus(
        incident.id,
        nextStatus,
        resolvedAt: nextStatus.isResolved ? controller.now : null,
      );
    } finally {
      if (mounted) {
        setState(() => _updatingStatus = false);
      }
    }
  }

  Future<void> _pickTreatmentDate(LeafLogController controller) async {
    final current = _treatedAt ?? controller.now;
    final lastDate = controller.now;
    final initialDate = current.isAfter(lastDate) ? lastDate : current;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2015),
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(() => _treatedAt = picked);
    }
  }

  Future<void> _saveTreatment(
    LeafLogController controller,
    PestIncidentRecord incident,
  ) async {
    if (_savingTreatment) return;
    if (!(_treatmentFormKey.currentState?.validate() ?? false)) return;

    setState(() {
      _savingTreatment = true;
      _formError = null;
    });

    try {
      await controller.repository.addTreatment(
        incidentId: incident.id,
        treatedAt: _treatedAt ?? controller.now,
        treatment: _treatmentController.text,
        note: _treatmentNoteController.text,
      );
      if (incident.status == PestStatus.active) {
        await controller.repository.updatePestIncidentStatus(
          incident.id,
          PestStatus.treating,
        );
      }
      if (mounted) {
        setState(() {
          _treatmentController.clear();
          _treatmentNoteController.clear();
          _treatedAt = controller.now;
          _showTreatmentForm = false;
          _savingTreatment = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _savingTreatment = false;
          _formError = 'Could not save this treatment. Please try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final now = controller.now;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final maxHeight = MediaQuery.of(context).size.height * 0.9;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: StreamBuilder<List<PestIncidentRecord>>(
        stream: _incidentsStream,
        builder: (context, incidentSnapshot) {
          final currentIncident = (incidentSnapshot.data ?? const [])
              .cast<PestIncidentRecord?>()
              .firstWhere(
                (item) => item?.id == widget.initialIncident.id,
                orElse: () => widget.initialIncident,
              )!;

          return StreamBuilder<List<PestTreatmentRecord>>(
            stream: _treatmentsStream,
            builder: (context, treatmentSnapshot) {
              final treatments =
                  treatmentSnapshot.data ?? const <PestTreatmentRecord>[];
              final progress = PestLogic.recoveryProgress(
                currentIncident,
                treatments: treatments,
              );
              final percent = (progress * 100).round();
              final openDays = PestLogic.daysOpen(currentIncident, now: now);
              final nextDue = PestLogic.nextTreatmentDue(
                currentIncident,
                treatments,
              );
              final overdue = PestLogic.isOverdueForTreatment(
                currentIncident,
                treatments,
                now: now,
              );

              final Color ringStart;
              final Color ringEnd;
              if (currentIncident.status.isResolved) {
                ringStart = LeafColors.sage;
                ringEnd = LeafColors.secondary;
              } else if (overdue ||
                  currentIncident.severity == PestSeverity.critical) {
                ringStart = scheme.error.withValues(alpha: 0.7);
                ringEnd = scheme.error;
              } else if (currentIncident.status == PestStatus.treating) {
                ringStart = LeafColors.tertiary.withValues(alpha: 0.75);
                ringEnd = LeafColors.tertiary;
              } else {
                ringStart = LeafColors.sage;
                ringEnd = scheme.primary;
              }

              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  LeafTheme.screenPadding,
                  4,
                  LeafTheme.screenPadding,
                  bottomInset + 24,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeSlideEntrance(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            label: 'Recovery progress $percent percent',
                            child: AnimatedProgressRing(
                              progress: progress,
                              size: 62,
                              strokeWidth: 6,
                              startColor: ringStart,
                              endColor: ringEnd,
                              child: currentIncident.status.isResolved
                                  ? const PhosphorIcon(
                                      PhosphorIconsFill.checkCircle,
                                      size: 24,
                                      color: LeafColors.secondary,
                                    )
                                  : AnimatedCounter(
                                      value: percent,
                                      suffix: '%',
                                      style: theme.textTheme.labelMedium?.copyWith(
                                        color: scheme.onSurface,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentIncident.pestName,
                                  style: theme.textTheme.headlineSmall,
                                ),
                                if (widget.plantName != null) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    widget.plantName!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: [
                                    PestSeverityChip(
                                      severity: currentIncident.severity,
                                      compact: true,
                                    ),
                                    PestStatusChip(
                                      status: currentIncident.status,
                                      compact: true,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    FadeSlideEntrance(
                      delay: const Duration(milliseconds: 30),
                      child: Text(
                        [
                          'Detected ${LeafDateUtils.formatShortDate(currentIncident.detectedAt, now: now)}',
                          currentIncident.status.isResolved
                              ? (openDays == 0
                                  ? 'Resolved same day'
                                  : 'Resolved in $openDays ${openDays == 1 ? 'day' : 'days'}')
                              : (openDays == 0
                                  ? 'Open today'
                                  : 'Open $openDays ${openDays == 1 ? 'day' : 'days'}'),
                        ].join(' · '),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    if (nextDue != null) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: overdue
                              ? scheme.errorContainer
                              : scheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: overdue
                                ? scheme.error.withValues(alpha: 0.35)
                                : scheme.outlineVariant,
                          ),
                        ),
                        child: Row(
                          children: [
                            PhosphorIcon(
                              overdue
                                  ? PhosphorIconsFill.warningCircle
                                  : PhosphorIconsRegular.clock,
                              size: 16,
                              color: overdue
                                  ? scheme.error
                                  : scheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                overdue
                                    ? 'Treatment overdue (${LeafDateUtils.relativeDueLabel(nextDue, now: now)})'
                                    : 'Next treatment due ${LeafDateUtils.relativeDueLabel(nextDue, now: now)}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: overdue
                                      ? scheme.onErrorContainer
                                      : scheme.onSurface,
                                  fontWeight: overdue
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (currentIncident.note != null &&
                        currentIncident.note!.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          currentIncident.note!.trim(),
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    FadeSlideEntrance(
                      delay: const Duration(milliseconds: 55),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status',
                            style: theme.textTheme.titleSmall,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final status in PestStatus.values)
                                ChoiceChip(
                                  label: Text(status.label),
                                  selected: currentIncident.status == status,
                                  onSelected: _updatingStatus
                                      ? null
                                      : (_) => _updateStatus(
                                            controller,
                                            currentIncident,
                                            status,
                                          ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Divider(color: scheme.outlineVariant),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Treatments',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: AnimatedCounter(
                                  value: treatments.length,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: scheme.onPrimaryContainer,
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.tonalIcon(
                          onPressed: () {
                            setState(() {
                              _showTreatmentForm = !_showTreatmentForm;
                              _formError = null;
                            });
                          },
                          icon: PhosphorIcon(
                            _showTreatmentForm
                                ? PhosphorIconsRegular.x
                                : PhosphorIconsRegular.plus,
                            size: 16,
                          ),
                          label: Text(
                            _showTreatmentForm ? 'Cancel' : 'Add treatment',
                          ),
                        ),
                      ],
                    ),
                    if (_showTreatmentForm) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: scheme.outlineVariant),
                        ),
                        child: Form(
                          key: _treatmentFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                controller: _treatmentController,
                                maxLength: 100,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  labelText: 'Treatment',
                                  hintText:
                                      'Neem oil spray, sticky traps, repot…',
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Enter the treatment applied.';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller: _treatmentNoteController,
                                minLines: 2,
                                maxLines: 3,
                                maxLength: 240,
                                decoration: const InputDecoration(
                                  labelText: 'Note (optional)',
                                  hintText: 'Dilution, leaf undersides…',
                                  alignLabelWithHint: true,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  OutlinedButton.icon(
                                    onPressed: () =>
                                        _pickTreatmentDate(controller),
                                    icon: const PhosphorIcon(
                                      PhosphorIconsRegular.calendarBlank,
                                      size: 16,
                                    ),
                                    label: Text(
                                      LeafDateUtils.formatShortDate(
                                        _treatedAt ?? now,
                                        now: now,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (_formError != null) ...[
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    PhosphorIcon(
                                      PhosphorIconsFill.warningCircle,
                                      size: 15,
                                      color: scheme.error,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        _formError!,
                                        style:
                                            theme.textTheme.bodySmall?.copyWith(
                                          color: scheme.error,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton(
                                  onPressed: _savingTreatment
                                      ? null
                                      : () => _saveTreatment(
                                            controller,
                                            currentIncident,
                                          ),
                                  child: Text(
                                    _savingTreatment
                                        ? 'Saving…'
                                        : 'Save treatment',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    if (treatmentSnapshot.connectionState ==
                            ConnectionState.waiting &&
                        !treatmentSnapshot.hasData)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (treatments.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          'No treatments logged yet. Record each application to track recovery cadence.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      )
                    else
                      for (var i = 0; i < treatments.length; i++) ...[
                        if (i > 0) const SizedBox(height: 8),
                        PestTreatmentTile(
                          treatment: treatments[i],
                          now: now,
                          onDelete: () => controller.repository.deleteTreatment(
                            treatments[i].id,
                          ),
                        ),
                      ],
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: scheme.error,
                          side: BorderSide(
                            color: scheme.error.withValues(alpha: 0.45),
                          ),
                        ),
                        onPressed: () => Navigator.of(context).pop(true),
                        icon: PhosphorIcon(
                          PhosphorIconsRegular.trash,
                          size: 16,
                          color: scheme.error,
                        ),
                        label: const Text('Delete incident'),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
