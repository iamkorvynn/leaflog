import 'package:material_ui/material_ui.dart';

import '../data/health_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/health_logic.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/health_widgets.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/phosphor_shim.dart';

/// Opens the modal bottom sheet for recording a plant health score snapshot.
///
/// Returns the newly inserted snapshot ID, or `null` when dismissed.
Future<int?> showHealthSnapshotForm(
  BuildContext context, {
  int? initialPlantId,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _HealthSnapshotFormSheet(initialPlantId: initialPlantId),
  );
}

class _HealthSnapshotFormSheet extends StatefulWidget {
  const _HealthSnapshotFormSheet({this.initialPlantId});

  final int? initialPlantId;

  @override
  State<_HealthSnapshotFormSheet> createState() =>
      _HealthSnapshotFormSheetState();
}

class _HealthSnapshotFormSheetState extends State<_HealthSnapshotFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();

  int? _selectedPlantId;
  int _scorePercent = 80;
  DateTime? _recordedAt;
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
    _recordedAt = controller.now;

    if (plants.isNotEmpty) {
      final hasInitial = widget.initialPlantId != null &&
          plants.any((p) => p.id == widget.initialPlantId);
      _selectedPlantId = hasInitial ? widget.initialPlantId : plants.first.id;
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(LeafLogController controller) async {
    final current = _recordedAt ?? controller.now;
    final lastDate = controller.now;
    final initialDate = current.isAfter(lastDate) ? lastDate : current;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2015),
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(() => _recordedAt = picked);
    }
  }

  void _applyComputedScore(LeafLogController controller) {
    final plantId = _selectedPlantId;
    if (plantId == null) return;
    final summary = controller.summaryForPlant(plantId);
    if (summary == null) return;
    setState(() {
      _scorePercent = HealthLogic.scoreFromSummary(summary);
      _error = null;
    });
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
      final clamped = HealthLogic.clampScore(_scorePercent);
      final id = await controller.repository.addHealthSnapshot(
        plantId: plantId,
        recordedAt: _recordedAt ?? controller.now,
        scorePercent: clamped,
        note: _noteController.text,
      );
      if (mounted) {
        Navigator.of(context).pop(id);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not save this snapshot. Please try again.';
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
            Text('Record snapshot', style: theme.textTheme.headlineSmall),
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
                    'Add a plant first to record a health snapshot.',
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
    final selectedSummary =
        validPlantId != null ? controller.summaryForPlant(validPlantId) : null;
    final computedScore = selectedSummary != null
        ? HealthLogic.scoreFromSummary(selectedSummary)
        : null;
    final grade = HealthLogic.gradeForScore(_scorePercent);
    final colors = healthGradeColors(grade, scheme);
    final chosenDate = _recordedAt ?? controller.now;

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
                'Record snapshot',
                style: theme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 16),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 30),
              child: DropdownButtonFormField<int>(
                initialValue: validPlantId,
                decoration: const InputDecoration(
                  labelText: 'Plant',
                ),
                items: [
                  for (final plant in plants)
                    DropdownMenuItem<int>(
                      value: plant.id,
                      child: Text(
                        plant.name,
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
            const SizedBox(height: 16),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 60),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          Text(
                            'Health score',
                            style: theme.textTheme.titleSmall,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: HealthGradeChip(
                                  grade: grade,
                                  compact: true,
                                ),
                              ),
                              const SizedBox(width: 10),
                              AnimatedCounter(
                                value: _scorePercent,
                                suffix: '%',
                                duration: const Duration(milliseconds: 220),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: scheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: colors.ringEnd,
                        thumbColor: colors.ringEnd,
                        inactiveTrackColor:
                            scheme.primaryContainer.withValues(alpha: 0.8),
                        overlayColor: colors.ringEnd.withValues(alpha: 0.14),
                      ),
                      child: Slider(
                        value: _scorePercent.toDouble(),
                        min: 0,
                        max: 100,
                        divisions: 100,
                        label: '$_scorePercent%',
                        onChanged: (value) {
                          setState(() {
                            _scorePercent = value.round();
                            _error = null;
                          });
                        },
                      ),
                    ),
                    Text(
                      grade.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    if (computedScore != null) ...[
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () => _applyComputedScore(controller),
                        icon: const PhosphorIcon(
                          PhosphorIconsRegular.sparkle,
                          size: 16,
                        ),
                        label: Text(
                          'Use current computed score ($computedScore%)',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 90),
              child: TextField(
                controller: _noteController,
                minLines: 2,
                maxLines: 4,
                maxLength: 300,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  hintText: 'Leaf colour, soil feel, recent changes…',
                  alignLabelWithHint: true,
                ),
              ),
            ),
            const SizedBox(height: 8),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 120),
              child: OutlinedButton.icon(
                onPressed: () => _pickDate(controller),
                icon: const PhosphorIcon(
                  PhosphorIconsRegular.calendarBlank,
                  size: 16,
                ),
                label: Text(
                  LeafDateUtils.formatShortDate(chosenDate, now: controller.now),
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
              delay: const Duration(milliseconds: 150),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _saving ? null : () => _save(controller),
                  child: Text(_saving ? 'Saving…' : 'Save snapshot'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
