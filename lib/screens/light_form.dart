import 'package:material_ui/material_ui.dart';

import '../data/light_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/light_logic.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/light_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Opens the modal bottom sheet for logging daily light exposure.
///
/// When [initialPlantId] is provided and exists in the user's collection, that
/// plant is pre-selected in the picker. Returns the inserted row ID or `null`.
Future<int?> showLightForm(
  BuildContext context, {
  int? initialPlantId,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _LightFormSheet(initialPlantId: initialPlantId),
  );
}

class _LightFormSheet extends StatefulWidget {
  const _LightFormSheet({this.initialPlantId});

  final int? initialPlantId;

  @override
  State<_LightFormSheet> createState() => _LightFormSheetState();
}

class _LightFormSheetState extends State<_LightFormSheet> {
  final _luxController = TextEditingController();
  final _locationController = TextEditingController();
  final _noteController = TextEditingController();

  int? _selectedPlantId;
  double _hours = 6.0;
  DateTime? _recordedAt;
  bool _initialized = false;
  bool _saving = false;
  Map<String, String> _errors = const {};
  String? _saveError;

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
      final chosen = hasInitial
          ? plants.firstWhere((p) => p.id == widget.initialPlantId)
          : plants.first;
      _selectedPlantId = chosen.id;
      _hours = LightLogic.targetHoursRange(chosen.lightLevel).midpoint;
    }
  }

  @override
  void dispose() {
    _luxController.dispose();
    _locationController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  int? _parseLux(Map<String, String> parseErrors) {
    final trimmed = _luxController.text.trim();
    if (trimmed.isEmpty) return null;
    final parsed = int.tryParse(trimmed);
    if (parsed == null) {
      parseErrors['intensityLux'] = 'Enter a whole number in lux.';
    }
    return parsed;
  }

  String _formatHours(double value) {
    if ((value - value.roundToDouble()).abs() < 0.05) {
      return '${value.round()} h';
    }
    return '${value.toStringAsFixed(1)} h';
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

  Future<void> _save(LeafLogController controller) async {
    if (_saving) return;

    final plantId = _selectedPlantId;
    final parseErrors = <String, String>{};
    final lux = _parseLux(parseErrors);

    final errors = {
      ...LightLogic.validateLog(
        hoursOfLight: _hours,
        intensityLux: lux,
        location: _locationController.text,
        note: _noteController.text,
      ),
      ...parseErrors,
    };

    if (plantId == null) {
      setState(() {
        _errors = errors;
        _saveError = 'Choose a plant before saving.';
      });
      return;
    }

    if (errors.isNotEmpty) {
      setState(() {
        _errors = errors;
        _saveError = null;
      });
      return;
    }

    setState(() {
      _saving = true;
      _errors = const {};
      _saveError = null;
    });

    try {
      final id = await controller.repository.addLightLog(
        plantId: plantId,
        recordedAt: _recordedAt ?? controller.now,
        hoursOfLight: _hours,
        intensityLux: lux,
        location: _locationController.text,
        note: _noteController.text,
      );
      if (mounted) {
        Navigator.of(context).pop(id);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _saveError = 'Could not save this light entry. Please try again.';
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
            Text('Log light exposure', style: theme.textTheme.headlineSmall),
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
                      PhosphorIconsDuotone.sun,
                      size: 22,
                      primaryColor: scheme.primary,
                      secondaryColor: LeafColors.sage,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Add a plant first to record daily light exposure.',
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

    final validPlant = plants.firstWhere(
      (p) => p.id == _selectedPlantId,
      orElse: () => plants.first,
    );
    final lightLevel = validPlant.lightLevel;
    final targetRange = LightLogic.targetHoursRange(lightLevel);
    final liveAdequacy = LightLogic.adequacyFor(_hours, lightLevel);
    final chosenDate = _recordedAt ?? controller.now;
    final parsedLuxPreview = int.tryParse(_luxController.text.trim());
    final luxHelper = parsedLuxPreview != null && parsedLuxPreview >= 0
        ? LightLogic.luxCategory(parsedLuxPreview)
        : 'Optional reading from a light meter';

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
            child: Text(
              'Log light exposure',
              style: theme.textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 25),
            child: DropdownButtonFormField<int>(
              initialValue: validPlant.id,
              decoration: InputDecoration(
                labelText: 'Plant',
                helperText:
                    '${lightLevel.label} target: ${targetRange.label} daily',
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
              onChanged: (value) {
                setState(() {
                  _selectedPlantId = value;
                  _saveError = null;
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Hours of light',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    Text(
                      _formatHours(_hours),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(width: 8),
                    LightAdequacyChip(
                      adequacy: liveAdequacy,
                      compact: true,
                    ),
                  ],
                ),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: LeafColors.secondary,
                    thumbColor: scheme.primary,
                    inactiveTrackColor:
                        scheme.primaryContainer.withValues(alpha: 0.85),
                    overlayColor: LeafColors.secondary.withValues(alpha: 0.14),
                  ),
                  child: Slider(
                    value: _hours,
                    min: LightLogic.minHoursInput,
                    max: LightLogic.maxHoursInput,
                    divisions: 32,
                    label: _formatHours(_hours),
                    semanticFormatterCallback: (value) =>
                        '${value.toStringAsFixed(1)} hours of light',
                    onChanged: (value) {
                      setState(() {
                        _hours = (value * 2).round() / 2.0;
                      });
                    },
                  ),
                ),
                Text(
                  LightLogic.recommendation(liveAdequacy, lightLevel),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 75),
            child: TextField(
              controller: _luxController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Intensity in lux (optional)',
                hintText: 'e.g. 4500',
                suffixText: 'lx',
                helperText: _errors['intensityLux'] == null ? luxHelper : null,
                errorText: _errors['intensityLux'],
              ),
              onChanged: (_) {
                setState(() {
                  if (_errors.containsKey('intensityLux')) {
                    _errors = Map<String, String>.from(_errors)
                      ..remove('intensityLux');
                  }
                });
              },
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 100),
            child: TextField(
              controller: _locationController,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: 'Location (optional)',
                hintText: 'e.g. East window sill',
                errorText: _errors['location'],
              ),
              onChanged: (_) {
                if (_errors.containsKey('location')) {
                  setState(() {
                    _errors = Map<String, String>.from(_errors)
                      ..remove('location');
                  });
                }
              },
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 120),
            child: TextField(
              controller: _noteController,
              minLines: 2,
              maxLines: 3,
              maxLength: LightLogic.maxNoteLength,
              decoration: InputDecoration(
                labelText: 'Note (optional)',
                hintText: 'Overcast morning, sheer curtain drawn…',
                alignLabelWithHint: true,
                errorText: _errors['note'],
              ),
            ),
          ),
          const SizedBox(height: 8),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 140),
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
          if (_saveError != null) ...[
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
                    _saveError!,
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
            delay: const Duration(milliseconds: 165),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : () => _save(controller),
                child: Text(_saving ? 'Saving…' : 'Save light log'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
