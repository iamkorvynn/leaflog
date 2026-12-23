import 'package:material_ui/material_ui.dart';

import '../data/weather_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/models/units.dart';
import '../domain/models/weather_records.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/weather_widgets.dart';

/// Opens the modal bottom sheet for manually logging a weather observation.
///
/// Returns the newly inserted weather entry ID, or `null` when dismissed.
Future<int?> showWeatherEntryForm(BuildContext context) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _WeatherEntryFormSheet(),
  );
}

class _WeatherEntryFormSheet extends StatefulWidget {
  const _WeatherEntryFormSheet();

  @override
  State<_WeatherEntryFormSheet> createState() => _WeatherEntryFormSheetState();
}

class _WeatherEntryFormSheetState extends State<_WeatherEntryFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _tempController = TextEditingController();
  final _humidityController = TextEditingController();
  final _rainfallController = TextEditingController();
  final _noteController = TextEditingController();

  WeatherCondition _condition = WeatherCondition.sunny;
  DateTime? _recordedAt;
  bool _initialized = false;
  bool _saving = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _recordedAt = LeafLogScope.of(context).now;
  }

  @override
  void dispose() {
    _tempController.dispose();
    _humidityController.dispose();
    _rainfallController.dispose();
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

  String? _validateTemp(String? raw, UnitSystem unit) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) return null;
    final parsed = double.tryParse(text);
    if (parsed == null) return 'Enter a valid number.';
    final min = unit == UnitSystem.metric ? -50.0 : -58.0;
    final max = unit == UnitSystem.metric ? 60.0 : 140.0;
    if (parsed < min || parsed > max) {
      return 'Range: ${min.round()} to ${max.round()}${unit.tempSuffix}.';
    }
    return null;
  }

  String? _validateHumidity(String? raw) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) return null;
    final parsed = int.tryParse(text);
    if (parsed == null) return 'Enter a whole number.';
    if (parsed < 0 || parsed > 100) return 'Range: 0 to 100%.';
    return null;
  }

  String? _validateRainfall(String? raw) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) return null;
    final parsed = double.tryParse(text);
    if (parsed == null) return 'Enter a valid number.';
    if (parsed < 0 || parsed > 500) return 'Range: 0 to 500 mm.';
    return null;
  }

  Future<void> _save(LeafLogController controller) async {
    if (_saving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final unit = controller.unitSystem;
      final tempText = _tempController.text.trim();
      final rawTemp = tempText.isEmpty ? null : double.parse(tempText);
      final tempC = rawTemp == null ? null : UnitConverter.tempToC(rawTemp, unit);

      final humidityText = _humidityController.text.trim();
      final humidityPct =
          humidityText.isEmpty ? null : int.parse(humidityText);

      final rainText = _rainfallController.text.trim();
      final rainfallMm = rainText.isEmpty ? null : double.parse(rainText);

      final id = await controller.repository.addWeatherEntry(
        recordedAt: _recordedAt ?? controller.now,
        condition: _condition,
        tempC: tempC,
        humidityPct: humidityPct,
        rainfallMm: rainfallMm,
        note: _noteController.text,
      );
      if (mounted) {
        Navigator.of(context).pop(id);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not save this weather entry. Please try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final unit = controller.unitSystem;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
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
                'Log weather',
                style: theme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 6),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 20),
              child: Text(
                'Record local conditions manually to guide watering forecasts.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 16),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 40),
              child: Text(
                'Condition',
                style: theme.textTheme.titleSmall,
              ),
            ),
            const SizedBox(height: 8),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 60),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final condition in WeatherCondition.values)
                    ChoiceChip(
                      selected: _condition == condition,
                      avatar: PhosphorIcon(
                        weatherConditionDuotoneIcon(condition),
                        size: 16,
                        color: _condition == condition
                            ? scheme.onPrimaryContainer
                            : scheme.onSurfaceVariant,
                      ),
                      label: Text(condition.label),
                      onSelected: (_) {
                        setState(() {
                          _condition = condition;
                          _error = null;
                        });
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 90),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _tempController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Temp (${unit.tempSuffix})',
                        hintText: unit == UnitSystem.metric ? '22' : '72',
                      ),
                      validator: (v) => _validateTemp(v, unit),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _humidityController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Humidity (%)',
                        hintText: '55',
                      ),
                      validator: _validateHumidity,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 110),
              child: TextFormField(
                controller: _rainfallController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Rainfall (mm)',
                  hintText: '0',
                ),
                validator: _validateRainfall,
              ),
            ),
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 130),
              child: TextFormField(
                controller: _noteController,
                minLines: 2,
                maxLines: 4,
                maxLength: 300,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  hintText: 'Breezy balcony, sudden shower, dry indoor heat…',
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
              delay: const Duration(milliseconds: 170),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _saving ? null : () => _save(controller),
                  child: Text(_saving ? 'Saving…' : 'Save weather entry'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
