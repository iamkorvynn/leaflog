import 'package:material_ui/material_ui.dart';

import '../data/fertilizer_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/fertilizer_logic.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/phosphor_shim.dart';

String _formatInitial(double value) {
  if (!value.isFinite) return '';
  if ((value - value.roundToDouble()).abs() < 0.005) {
    return value.round().toString();
  }
  return value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
}

/// Opens the modal bottom sheet for logging a fertilizer application.
///
/// Optional initial mix values can be passed from the mix calculator so users
/// can save a calculated batch with minimal typing. Returns the inserted row
/// ID, or `null` if dismissed.
Future<int?> showFertilizerForm(
  BuildContext context, {
  int? initialPlantId,
  double? initialConcentrationMlPerL,
  double? initialVolumeMl,
  double? initialNitrogenPct,
  double? initialPhosphorusPct,
  double? initialPotassiumPct,
  String? initialNote,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _FertilizerFormSheet(
      initialPlantId: initialPlantId,
      initialConcentrationMlPerL: initialConcentrationMlPerL,
      initialVolumeMl: initialVolumeMl,
      initialNitrogenPct: initialNitrogenPct,
      initialPhosphorusPct: initialPhosphorusPct,
      initialPotassiumPct: initialPotassiumPct,
      initialNote: initialNote,
    ),
  );
}

class _FertilizerFormSheet extends StatefulWidget {
  const _FertilizerFormSheet({
    this.initialPlantId,
    this.initialConcentrationMlPerL,
    this.initialVolumeMl,
    this.initialNitrogenPct,
    this.initialPhosphorusPct,
    this.initialPotassiumPct,
    this.initialNote,
  });

  final int? initialPlantId;
  final double? initialConcentrationMlPerL;
  final double? initialVolumeMl;
  final double? initialNitrogenPct;
  final double? initialPhosphorusPct;
  final double? initialPotassiumPct;
  final String? initialNote;

  @override
  State<_FertilizerFormSheet> createState() => _FertilizerFormSheetState();
}

class _FertilizerFormSheetState extends State<_FertilizerFormSheet> {
  final _productController = TextEditingController();
  final _concController = TextEditingController();
  final _volumeController = TextEditingController();
  final _nController = TextEditingController();
  final _pController = TextEditingController();
  final _kController = TextEditingController();
  final _noteController = TextEditingController();

  int? _selectedPlantId;
  DateTime? _appliedAt;
  bool _initialized = false;
  bool _saving = false;
  Map<String, String> _errors = const {};
  String? _saveError;

  @override
  void initState() {
    super.initState();
    if (widget.initialConcentrationMlPerL != null) {
      _concController.text = _formatInitial(widget.initialConcentrationMlPerL!);
    }
    if (widget.initialVolumeMl != null) {
      _volumeController.text = _formatInitial(widget.initialVolumeMl!);
    }
    if (widget.initialNitrogenPct != null) {
      _nController.text = _formatInitial(widget.initialNitrogenPct!);
    }
    if (widget.initialPhosphorusPct != null) {
      _pController.text = _formatInitial(widget.initialPhosphorusPct!);
    }
    if (widget.initialPotassiumPct != null) {
      _kController.text = _formatInitial(widget.initialPotassiumPct!);
    }
    if (widget.initialNote != null) {
      _noteController.text = widget.initialNote!;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final controller = LeafLogScope.of(context);
    final plants = controller.plants;
    _appliedAt = controller.now;

    if (plants.isNotEmpty) {
      final hasInitial = widget.initialPlantId != null &&
          plants.any((p) => p.id == widget.initialPlantId);
      _selectedPlantId = hasInitial ? widget.initialPlantId : plants.first.id;
    }
  }

  @override
  void dispose() {
    _productController.dispose();
    _concController.dispose();
    _volumeController.dispose();
    _nController.dispose();
    _pController.dispose();
    _kController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  double? _parseOptionalDouble(String raw) {
    final trimmed = raw.trim().replaceAll(',', '.');
    if (trimmed.isEmpty) return null;
    return double.tryParse(trimmed);
  }

  Future<void> _pickDate(LeafLogController controller) async {
    final current = _appliedAt ?? controller.now;
    final lastDate = controller.now;
    final initialDate = current.isAfter(lastDate) ? lastDate : current;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2015),
      lastDate: lastDate,
    );
    if (picked != null && mounted) {
      setState(() => _appliedAt = picked);
    }
  }

  Future<void> _save(LeafLogController controller) async {
    if (_saving) return;

    final plantId = _selectedPlantId;
    final productName = _productController.text;
    final conc = _parseOptionalDouble(_concController.text);
    final vol = _parseOptionalDouble(_volumeController.text);

    double? parsePct(TextEditingController ctrl, String key, Map<String, String> out) {
      final trimmed = ctrl.text.trim();
      if (trimmed.isEmpty) return null;
      final parsed = double.tryParse(trimmed.replaceAll(',', '.'));
      if (parsed == null) {
        out[key] = 'Enter a number between 0 and 100.';
      }
      return parsed;
    }

    final parseErrors = <String, String>{};
    if (_volumeController.text.trim().isEmpty) {
      parseErrors['volumeMl'] = 'Enter a mix volume in mL.';
    } else if (vol == null) {
      parseErrors['volumeMl'] = 'Enter a valid number in mL.';
    }

    final nPct = parsePct(_nController, 'nitrogenPct', parseErrors);
    final pPct = parsePct(_pController, 'phosphorusPct', parseErrors);
    final kPct = parsePct(_kController, 'potassiumPct', parseErrors);

    final errors = {
      ...FertilizerLogic.validateMix(
        productName: productName,
        concentrationMlPerL: conc,
        volumeMl: vol,
        nitrogenPct: nPct,
        phosphorusPct: pPct,
        potassiumPct: kPct,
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
      final id = await controller.repository.addFertilizerLog(
        plantId: plantId,
        appliedAt: _appliedAt ?? controller.now,
        productName: productName,
        concentrationMlPerL: conc!,
        volumeMl: vol!,
        nitrogenPct: nPct,
        phosphorusPct: pPct,
        potassiumPct: kPct,
        note: _noteController.text,
      );
      if (mounted) {
        Navigator.of(context).pop(id);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _saveError = 'Could not save this feeding. Please try again.';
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
            Text('Log feeding', style: theme.textTheme.headlineSmall),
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
                      PhosphorIconsDuotone.flask,
                      size: 22,
                      primaryColor: scheme.primary,
                      secondaryColor: LeafColors.sage,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Add a plant first to log a fertilizer feeding.',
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
    final chosenDate = _appliedAt ?? controller.now;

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
            child: Text('Log feeding', style: theme.textTheme.headlineSmall),
          ),
          const SizedBox(height: 16),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 25),
            child: DropdownButtonFormField<int>(
              initialValue: validPlantId,
              decoration: const InputDecoration(labelText: 'Plant'),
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
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 50),
            child: TextField(
              controller: _productController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Product name',
                hintText: 'e.g. Liquid houseplant food',
                errorText: _errors['productName'],
              ),
              onChanged: (_) {
                if (_errors.containsKey('productName')) {
                  setState(() {
                    _errors = Map<String, String>.from(_errors)
                      ..remove('productName');
                  });
                }
              },
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 75),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _concController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Conc. (mL/L)',
                      hintText: 'e.g. 2.5',
                      errorText: _errors['concentrationMlPerL'],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _volumeController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Mix volume (mL)',
                      hintText: 'e.g. 1000',
                      errorText: _errors['volumeMl'],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'N-P-K % (optional)',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _nController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'N %',
                          errorText: _errors['nitrogenPct'],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _pController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'P %',
                          errorText: _errors['phosphorusPct'],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _kController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'K %',
                          errorText: _errors['potassiumPct'],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 125),
            child: TextField(
              controller: _noteController,
              minLines: 2,
              maxLines: 3,
              maxLength: 300,
              decoration: const InputDecoration(
                labelText: 'Note (optional)',
                hintText: 'Applied to moist soil, half rate for new leaves…',
                alignLabelWithHint: true,
              ),
            ),
          ),
          const SizedBox(height: 8),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 145),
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
            delay: const Duration(milliseconds: 170),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : () => _save(controller),
                child: Text(_saving ? 'Saving…' : 'Save feeding'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
