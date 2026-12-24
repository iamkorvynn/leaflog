import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../data/leaflog_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/validators.dart';
import '../domain/models/light_level.dart';
import '../domain/models/plant_records.dart';
import '../domain/models/units.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/plant_photo.dart';

/// Add or edit a plant with full validation, unit-aware climate targets,
/// optional camera/gallery photo picker, and interval steppers.
class AddEditPlantScreen extends StatefulWidget {
  const AddEditPlantScreen({
    super.key,
    this.existingPlant,
  });

  final PlantRecord? existingPlant;

  bool get isEditing => existingPlant != null;

  @override
  State<AddEditPlantScreen> createState() => _AddEditPlantScreenState();
}

class _AddEditPlantScreenState extends State<AddEditPlantScreen> {
  final _nameCtrl = TextEditingController();
  final _speciesCtrl = TextEditingController();
  final _roomCtrl = TextEditingController();
  final _tempCtrl = TextEditingController();
  final _humidityCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  LightLevel _lightLevel = LightLevel.brightIndirect;
  int _waterInterval = 7;
  bool _enableFertilize = false;
  int _fertilizeInterval = 30;
  bool _enablePrune = false;
  int _pruneInterval = 90;
  bool _enableMist = false;
  int _mistInterval = 3;
  DateTime? _lastWateredAt;
  String? _photoPath;

  String? _nameError;
  String? _tempError;
  String? _humidityError;
  int _errorShakeCount = 0;
  bool _saving = false;
  bool _initializedUnits = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingPlant;
    if (existing != null) {
      _nameCtrl.text = existing.name;
      _speciesCtrl.text = existing.species ?? '';
      _roomCtrl.text = existing.room ?? '';
      _humidityCtrl.text = existing.targetHumidityPct?.toString() ?? '';
      _notesCtrl.text = existing.notes ?? '';
      _lightLevel = existing.lightLevel;
      _waterInterval = existing.waterIntervalDays;
      _enableFertilize = existing.fertilizeIntervalDays != null;
      _fertilizeInterval = existing.fertilizeIntervalDays ?? 30;
      _enablePrune = existing.pruneIntervalDays != null;
      _pruneInterval = existing.pruneIntervalDays ?? 90;
      _enableMist = existing.mistIntervalDays != null;
      _mistInterval = existing.mistIntervalDays ?? 3;
      _lastWateredAt = existing.lastWateredAt;
      _photoPath = existing.photoPath;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initializedUnits) return;
    _initializedUnits = true;
    final existing = widget.existingPlant;
    if (existing?.targetTempC != null) {
      final units = LeafLogScope.of(context).unitSystem;
      final value = UnitConverter.tempFromC(existing!.targetTempC!, units);
      _tempCtrl.text = value.toStringAsFixed(value == value.roundToDouble() ? 0 : 1);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _speciesCtrl.dispose();
    _roomCtrl.dispose();
    _tempCtrl.dispose();
    _humidityCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(
        source: source,
        maxWidth: 1200,
        imageQuality: 85,
      );
      if (file != null && mounted) {
        setState(() => _photoPath = file.path);
      }
    } on Object catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not pick photo: $e')),
      );
    }
  }

  void _showPhotoOptions() {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const PhosphorIcon(PhosphorIconsRegular.camera),
                title: const Text('Take a photo'),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickPhoto(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const PhosphorIcon(PhosphorIconsRegular.image),
                title: const Text('Choose from gallery'),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickPhoto(ImageSource.gallery);
                },
              ),
              if (_photoPath != null)
                ListTile(
                  leading: PhosphorIcon(
                    PhosphorIconsRegular.trash,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: Text(
                    'Remove photo',
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _photoPath = null);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickLastWateredDate() async {
    final now = LeafLogScope.of(context).now;
    final picked = await showDatePicker(
      context: context,
      initialDate: _lastWateredAt ?? now,
      firstDate: DateTime(2015),
      lastDate: now,
    );
    if (picked != null && mounted) {
      setState(() => _lastWateredAt = picked);
    }
  }

  Future<void> _save() async {
    final controller = LeafLogScope.of(context);
    final units = controller.unitSystem;

    final nameErr = LeafValidators.validatePlantName(_nameCtrl.text);

    double? tempC;
    String? tempErr;
    final rawTemp = _tempCtrl.text.trim();
    if (rawTemp.isNotEmpty) {
      final parsed = double.tryParse(rawTemp);
      if (parsed == null) {
        tempErr = 'Enter a valid number.';
      } else {
        tempC = UnitConverter.tempToC(parsed, units);
        tempErr = LeafValidators.validateTargetTempC(tempC);
      }
    }

    int? humidity;
    String? humidityErr;
    final rawHumidity = _humidityCtrl.text.trim();
    if (rawHumidity.isNotEmpty) {
      final parsed = int.tryParse(rawHumidity);
      if (parsed == null) {
        humidityErr = 'Enter a whole number.';
      } else {
        humidity = parsed;
        humidityErr = LeafValidators.validateTargetHumidity(humidity);
      }
    }

    if (nameErr != null || tempErr != null || humidityErr != null) {
      setState(() {
        _nameError = nameErr;
        _tempError = tempErr;
        _humidityError = humidityErr;
        _errorShakeCount++;
      });
      return;
    }

    setState(() {
      _nameError = null;
      _tempError = null;
      _humidityError = null;
      _saving = true;
    });

    final draft = PlantDraft(
      name: _nameCtrl.text.trim(),
      species: _speciesCtrl.text.trim(),
      room: _roomCtrl.text.trim(),
      lightLevel: _lightLevel,
      waterIntervalDays: _waterInterval,
      fertilizeIntervalDays: _enableFertilize ? _fertilizeInterval : null,
      pruneIntervalDays: _enablePrune ? _pruneInterval : null,
      mistIntervalDays: _enableMist ? _mistInterval : null,
      targetTempC: tempC,
      targetHumidityPct: humidity,
      photoPath: _photoPath,
      notes: _notesCtrl.text.trim(),
      lastWateredAt: _lastWateredAt,
      lastFertilizedAt: widget.existingPlant?.lastFertilizedAt,
      lastPrunedAt: widget.existingPlant?.lastPrunedAt,
      lastMistedAt: widget.existingPlant?.lastMistedAt,
      isArchived: widget.existingPlant?.isArchived ?? false,
    );

    try {
      if (widget.isEditing) {
        await controller.updatePlant(widget.existingPlant!.id, draft);
      } else {
        await controller.createPlant(draft);
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save plant: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final units = controller.unitSystem;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final suggestedRooms = controller.distinctRooms;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Close',
          onPressed: () => Navigator.of(context).pop(),
          icon: const PhosphorIcon(PhosphorIconsRegular.x, size: 22),
        ),
        title: Text(widget.isEditing ? 'Edit plant' : 'Add plant'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          LeafTheme.screenPadding,
          8,
          LeafTheme.screenPadding,
          36,
        ),
        children: [
          FadeSlideEntrance(
            child: GestureDetector(
              onTap: _showPhotoOptions,
              child: Container(
                height: 170,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PlantPhoto(photoPath: _photoPath),
                    Positioned(
                      right: 12,
                      bottom: 12,
                      child: FilledButton.tonalIcon(
                        onPressed: _showPhotoOptions,
                        icon: PhosphorIcon(
                          _photoPath == null
                              ? PhosphorIconsRegular.camera
                              : PhosphorIconsRegular.pencilSimple,
                          size: 16,
                        ),
                        label: Text(
                          _photoPath == null ? 'Add photo' : 'Change photo',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 30),
            child: ShakingField(
              triggerCount: _errorShakeCount,
              child: TextField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                onChanged: (_) {
                  if (_nameError != null) setState(() => _nameError = null);
                },
                decoration: InputDecoration(
                  labelText: 'Plant name *',
                  hintText: 'e.g. Living room fern',
                  errorText: _nameError,
                  prefixIcon: _nameError != null
                      ? PhosphorIcon(
                          PhosphorIconsFill.warningCircle,
                          size: 18,
                          color: scheme.error,
                        )
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 60),
            child: TextField(
              controller: _speciesCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Species (optional)',
                hintText: 'Free text, e.g. Nephrolepis exaltata',
              ),
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 90),
            child: TextField(
              controller: _roomCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Room or spot',
                hintText: 'e.g. Bedroom, Balcony',
              ),
            ),
          ),
          if (suggestedRooms.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final room in suggestedRooms)
                  ActionChip(
                    label: Text(room),
                    onPressed: () => setState(() => _roomCtrl.text = room),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 22),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Light level', style: theme.textTheme.labelLarge),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final level in LightLevel.values)
                      ChoiceChip(
                        avatar: PhosphorIcon(
                          LeafIcons.forLightLevel(
                            level,
                            style: _lightLevel == level
                                ? PhosphorIconsStyle.fill
                                : PhosphorIconsStyle.regular,
                          ),
                          size: 16,
                        ),
                        label: Text(level.label),
                        selected: _lightLevel == level,
                        onSelected: (_) => setState(() => _lightLevel = level),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Care schedule', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          _IntervalStepperCard(
            icon: PhosphorIconsDuotone.drop,
            label: 'Watering',
            days: _waterInterval,
            onChanged: (v) => setState(() => _waterInterval = v),
          ),
          const SizedBox(height: 10),
          InkWell(
            borderRadius: BorderRadius.circular(LeafTheme.radiusInput),
            onTap: _pickLastWateredDate,
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Last watered date',
                suffixIcon: PhosphorIcon(
                  PhosphorIconsRegular.calendarBlank,
                  size: 18,
                ),
              ),
              child: Text(
                _lastWateredAt == null
                    ? 'Not recorded yet (schedule starts today)'
                    : LeafDateUtils.formatShortDate(
                        _lastWateredAt!,
                        now: controller.now,
                      ),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: _lastWateredAt == null
                      ? scheme.onSurfaceVariant
                      : scheme.onSurface,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          _OptionalIntervalCard(
            icon: PhosphorIconsDuotone.flask,
            label: 'Fertilizing',
            enabled: _enableFertilize,
            days: _fertilizeInterval,
            onToggle: (v) => setState(() => _enableFertilize = v),
            onChanged: (v) => setState(() => _fertilizeInterval = v),
          ),
          const SizedBox(height: 10),
          _OptionalIntervalCard(
            icon: PhosphorIconsDuotone.sprayBottle,
            label: 'Misting',
            enabled: _enableMist,
            days: _mistInterval,
            onToggle: (v) => setState(() => _enableMist = v),
            onChanged: (v) => setState(() => _mistInterval = v),
          ),
          const SizedBox(height: 10),
          _OptionalIntervalCard(
            icon: PhosphorIconsDuotone.scissors,
            label: 'Pruning',
            enabled: _enablePrune,
            days: _pruneInterval,
            onToggle: (v) => setState(() => _enablePrune = v),
            onChanged: (v) => setState(() => _pruneInterval = v),
          ),
          const SizedBox(height: 24),
          Text('Environment (optional)', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tempCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Target temp (${units.tempSuffix})',
                    errorText: _tempError,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _humidityCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Humidity (%)',
                    errorText: _humidityError,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _notesCtrl,
            minLines: 2,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Notes',
              hintText: 'Soil mix, pot size, watering quirks…',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 28),
          BouncyPress(
            onTap: _saving ? null : _save,
            child: FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: PhosphorIcon(
                widget.isEditing
                    ? PhosphorIconsRegular.check
                    : PhosphorIconsRegular.leaf,
                size: 18,
              ),
              label: Text(
                _saving
                    ? 'Saving…'
                    : (widget.isEditing ? 'Save changes' : 'Save plant'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IntervalStepperCard extends StatelessWidget {
  const _IntervalStepperCard({
    required this.icon,
    required this.label,
    required this.days,
    required this.onChanged,
  });

  final PhosphorIconData icon;
  final String label;
  final int days;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      color: scheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            LeafIcons.duotone(icon, size: 22, primaryColor: scheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.titleSmall),
                  Text(
                    days == 1 ? 'Every day' : 'Every $days days',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              tooltip: 'Decrease days',
              onPressed: days > 1 ? () => onChanged(days - 1) : null,
              icon: const PhosphorIcon(PhosphorIconsRegular.minus, size: 16),
            ),
            SizedBox(
              width: 40,
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 160),
                  child: Text(
                    '$days',
                    key: ValueKey(days),
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ),
            ),
            IconButton.filledTonal(
              tooltip: 'Increase days',
              onPressed: days < 730 ? () => onChanged(days + 1) : null,
              icon: const PhosphorIcon(PhosphorIconsRegular.plus, size: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionalIntervalCard extends StatelessWidget {
  const _OptionalIntervalCard({
    required this.icon,
    required this.label,
    required this.enabled,
    required this.days,
    required this.onToggle,
    required this.onChanged,
  });

  final PhosphorIconData icon;
  final String label;
  final bool enabled;
  final int days;
  final ValueChanged<bool> onToggle;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      color: scheme.surfaceContainer,
      child: Column(
        children: [
          SwitchListTile(
            secondary: LeafIcons.duotone(
              icon,
              size: 22,
              primaryColor: enabled ? scheme.primary : scheme.onSurfaceVariant,
              secondaryColor: LeafColors.sage,
            ),
            title: Text(label, style: theme.textTheme.titleSmall),
            subtitle: Text(
              enabled ? (days == 1 ? 'Every day' : 'Every $days days') : 'Off',
              style: theme.textTheme.bodySmall,
            ),
            value: enabled,
            onChanged: onToggle,
          ),
          if (enabled)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                children: [
                  Text('Interval (days)', style: theme.textTheme.bodySmall),
                  const Spacer(),
                  IconButton.filledTonal(
                    tooltip: 'Decrease $label interval',
                    onPressed: days > 1 ? () => onChanged(days - 1) : null,
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.minus,
                      size: 16,
                    ),
                  ),
                  SizedBox(
                    width: 44,
                    child: Center(
                      child: Text('$days', style: theme.textTheme.titleMedium),
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Increase $label interval',
                    onPressed: days < 730 ? () => onChanged(days + 1) : null,
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.plus,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
