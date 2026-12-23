import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/measurement_trends.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/logic/validators.dart';
import '../domain/models/care_action.dart';
import '../domain/models/due_status.dart';
import '../domain/models/units.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/plant_photo.dart';
import '../widgets/stat_tile.dart';
import 'add_edit_plant_screen.dart';
import 'fertilizer_screen.dart';
import 'health_screen.dart';
import 'light_screen.dart';
import 'pest_screen.dart';
import 'propagation_screen.dart';

/// Plant detail screen featuring Hero photo header, animated health ring,
/// care stat tiles, next-care schedule with snooze/skip, quick log actions,
/// growth measurements with trend calculations, and filterable care history.
class PlantDetailScreen extends StatefulWidget {
  const PlantDetailScreen({super.key, required this.plantId});

  final int plantId;

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  CareActionType? _historyFilter;

  Future<void> _logCare(CareActionType action) async {
    final controller = LeafLogScope.of(context);
    final plant = controller.plantById(widget.plantId);
    if (plant == null) return;
    final logId = await controller.completeCareAction(
      plantId: plant.id,
      action: action,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${action.pastTense} ${plant.name}'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => controller.undoCareLog(logId),
          ),
        ),
      );
  }

  Future<void> _skipCare(CareActionType action) async {
    final controller = LeafLogScope.of(context);
    final plant = controller.plantById(widget.plantId);
    if (plant == null) return;
    final logId = await controller.skipCareAction(
      plantId: plant.id,
      action: action,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Skipped ${action.label.toLowerCase()} for ${plant.name}'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => controller.undoCareLog(logId),
          ),
        ),
      );
  }

  Future<void> _confirmDelete() async {
    final controller = LeafLogScope.of(context);
    final plant = controller.plantById(widget.plantId);
    if (plant == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete ${plant.name}?'),
        content: const Text(
          'This removes its care schedule, history, and growth notes. You can undo right after deleting.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    final snapshot = await controller.deletePlantWithSnapshot(plant.id);
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    if (snapshot != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Deleted ${plant.name}'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () => controller.restorePlantSnapshot(snapshot),
            ),
          ),
        );
    }
  }

  Future<void> _openAddGrowthSheet() async {
    final controller = LeafLogScope.of(context);
    final units = controller.unitSystem;
    final heightCtrl = TextEditingController();
    final leavesCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    DateTime recordedAt = controller.now;
    String? error;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetCtx) => StatefulBuilder(
        builder: (context, setModalState) {
          final theme = Theme.of(context);
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              20,
              4,
              20,
              MediaQuery.of(context).viewInsets.bottom + 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Log growth note', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: heightCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Height (${units.lengthSuffix})',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: leavesCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Leaf count',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteCtrl,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Observation note',
                    hintText: 'New leaf unfurling, healthier colour…',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: recordedAt,
                      firstDate: DateTime(2015),
                      lastDate: controller.now,
                    );
                    if (picked != null) {
                      setModalState(() => recordedAt = picked);
                    }
                  },
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.calendarBlank,
                    size: 16,
                  ),
                  label: Text(
                    LeafDateUtils.formatShortDate(recordedAt, now: controller.now),
                  ),
                ),
                if (error != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    error!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      double? heightCm;
                      final rawH = heightCtrl.text.trim();
                      if (rawH.isNotEmpty) {
                        final parsed = double.tryParse(rawH);
                        if (parsed == null) {
                          setModalState(() => error = 'Enter a valid height.');
                          return;
                        }
                        heightCm = UnitConverter.lengthToCm(parsed, units);
                      }

                      int? leaves;
                      final rawL = leavesCtrl.text.trim();
                      if (rawL.isNotEmpty) {
                        final parsed = int.tryParse(rawL);
                        if (parsed == null) {
                          setModalState(
                            () => error = 'Leaf count must be a whole number.',
                          );
                          return;
                        }
                        leaves = parsed;
                      }

                      final err = LeafValidators.validateGrowthEntry(
                        heightCm: heightCm,
                        leafCount: leaves,
                        note: noteCtrl.text,
                      );
                      if (err != null) {
                        setModalState(() => error = err);
                        return;
                      }

                      await controller.addGrowthNote(
                        plantId: widget.plantId,
                        recordedAt: recordedAt,
                        heightCm: heightCm,
                        leafCount: leaves,
                        note: noteCtrl.text,
                      );
                      if (sheetCtx.mounted) Navigator.pop(sheetCtx);
                    },
                    child: const Text('Save growth note'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final summary = controller.summaryForPlant(widget.plantId);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final units = controller.unitSystem;
    final now = controller.now;

    if (summary == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Plant not found.')),
      );
    }

    final plant = summary.plant;
    final enabledSchedules =
        summary.schedules.where((s) => s.isEnabled).toList()
          ..sort(
            (a, b) => a.actionType.sortOrder.compareTo(b.actionType.sortOrder),
          );
    final logs = controller.logsForPlant(plant.id, action: _historyFilter);
    final growthNotes = controller.growthNotesForPlant(plant.id);
    final trend = MeasurementTrends.summarize(growthNotes);
    final isOverdue = summary.primaryStatus == DueStatus.overdue;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 270,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton.filledTonal(
                tooltip: 'Back',
                style: IconButton.styleFrom(
                  backgroundColor: scheme.surface.withValues(alpha: 0.88),
                ),
                onPressed: () => Navigator.of(context).pop(),
                icon: const PhosphorIcon(
                  PhosphorIconsRegular.arrowLeft,
                  size: 20,
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: PopupMenuButton<String>(
                  tooltip: 'More options',
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: scheme.surface.withValues(alpha: 0.88),
                    ),
                    child: const PhosphorIcon(
                      PhosphorIconsRegular.dotsThreeVertical,
                      size: 20,
                    ),
                  ),
                  onSelected: (value) async {
                    if (value == 'edit') {
                      await Navigator.of(context).push(
                        LeafPageRoute(
                          slideFromBottom: true,
                          builder: (_) => AddEditPlantScreen(existingPlant: plant),
                        ),
                      );
                    } else if (value == 'archive') {
                      await controller.setPlantArchived(
                        plant.id,
                        archived: !plant.isArchived,
                      );
                    } else if (value == 'delete') {
                      await _confirmDelete();
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: PhosphorIcon(PhosphorIconsRegular.pencilSimple),
                        title: Text('Edit plant'),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'archive',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const PhosphorIcon(PhosphorIconsRegular.archive),
                        title: Text(plant.isArchived ? 'Unarchive' : 'Archive'),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: PhosphorIcon(
                          PhosphorIconsRegular.trash,
                          color: scheme.error,
                        ),
                        title: Text(
                          'Delete',
                          style: TextStyle(color: scheme.error),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: PlantPhoto(
                photoPath: plant.photoPath,
                heroTag: 'plant-photo-${plant.id}',
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              LeafTheme.screenPadding,
              18,
              LeafTheme.screenPadding,
              40,
            ),
            sliver: SliverList.list(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plant.name,
                            style: theme.textTheme.headlineMedium,
                          ),
                          if (plant.species?.isNotEmpty == true) ...[
                            const SizedBox(height: 2),
                            Text(
                              plant.species!,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              Chip(
                                avatar: PhosphorIcon(
                                  PhosphorIconsRegular.houseLine,
                                  size: 14,
                                  color: scheme.primary,
                                ),
                                label: Text(plant.displayRoom),
                                visualDensity: VisualDensity.compact,
                              ),
                              if (plant.isArchived)
                                const Chip(
                                  label: Text('Archived'),
                                  visualDensity: VisualDensity.compact,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    AnimatedProgressRing(
                      progress: summary.healthScore,
                      size: 74,
                      strokeWidth: 7.5,
                      startColor: isOverdue ? scheme.error : LeafColors.sage,
                      endColor: isOverdue ? scheme.error : LeafColors.secondary,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedCounter(
                            value: (summary.healthScore * 100).round(),
                            suffix: '%',
                            style: theme.textTheme.titleSmall,
                          ),
                          Text(
                            'Care',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 9,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                FadeSlideEntrance(
                  child: GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.35,
                    children: [
                      StatTile(
                        icon: PhosphorIconsDuotone.drop,
                        label: 'Water',
                        valueText: 'Every ${plant.waterIntervalDays}d',
                        subtitle: summary.nextWaterDue != null
                            ? LeafDateUtils.relativeDueLabel(
                                summary.nextWaterDue!,
                                now: now,
                              )
                            : null,
                        accentColor: LeafColors.secondary,
                      ),
                      StatTile(
                        icon: LeafIcons.forLightLevel(
                          plant.lightLevel,
                          style: PhosphorIconsStyle.duotone,
                        ),
                        label: 'Light',
                        valueText: plant.lightLevel.shortLabel,
                        subtitle: plant.lightLevel.label,
                      ),
                      StatTile(
                        icon: PhosphorIconsDuotone.thermometer,
                        label: 'Temperature',
                        valueText: plant.targetTempC != null
                            ? UnitConverter.formatTemp(
                                plant.targetTempC!,
                                units,
                              )
                            : 'Not set',
                        accentColor: LeafColors.tertiary,
                      ),
                      StatTile(
                        icon: PhosphorIconsDuotone.cloudRain,
                        label: 'Humidity',
                        valueText: plant.targetHumidityPct != null
                            ? '${plant.targetHumidityPct}%'
                            : 'Not set',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('Log care', style: theme.textTheme.titleLarge),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final action in CareActionType.values)
                      BouncyPress(
                        onTap: () => _logCare(action),
                        child: FilledButton.tonalIcon(
                          onPressed: () => _logCare(action),
                          icon: PhosphorIcon(
                            LeafIcons.forCareAction(
                              action,
                              style: PhosphorIconsStyle.duotone,
                            ),
                            size: 18,
                          ),
                          label: Text(action.pastTense),
                        ),
                      ),
                  ],
                ),
                if (enabledSchedules.isNotEmpty) ...[
                  const SizedBox(height: 26),
                  Text('Schedule', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  for (final schedule in enabledSchedules) ...[
                    Builder(
                      builder: (context) {
                        final task = ScheduleCalculator.evaluateTask(
                          plant,
                          schedule,
                          now: now,
                        );
                        final late = task.status == DueStatus.overdue;
                        return Card(
                          color: scheme.surfaceContainer,
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    LeafIcons.duotone(
                                      LeafIcons.forCareAction(
                                        schedule.actionType,
                                        style: PhosphorIconsStyle.duotone,
                                      ),
                                      size: 22,
                                      primaryColor: late
                                          ? scheme.error
                                          : scheme.primary,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${schedule.actionType.label} · every ${schedule.intervalDays}d',
                                            style: theme.textTheme.titleSmall,
                                          ),
                                          Text(
                                            LeafDateUtils.relativeDueLabel(
                                              task.effectiveDueDate,
                                              now: now,
                                            ),
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                              color: late
                                                  ? scheme.error
                                                  : scheme.onSurfaceVariant,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (task.status == DueStatus.snoozed)
                                      TextButton(
                                        onPressed: () =>
                                            controller.clearSnooze(schedule.id),
                                        child: const Text('Unsnooze'),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: Wrap(
                                    alignment: WrapAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 4,
                                    runSpacing: 6,
                                    children: [
                                      Wrap(
                                        spacing: 4,
                                        children: [
                                          TextButton.icon(
                                            onPressed: () =>
                                                controller.snoozeSchedule(
                                              schedule.id,
                                              days: 2,
                                            ),
                                            icon: const PhosphorIcon(
                                              PhosphorIconsRegular.clock,
                                              size: 16,
                                            ),
                                            label: const Text('Snooze 2d'),
                                          ),
                                          TextButton.icon(
                                            onPressed: () =>
                                                _skipCare(schedule.actionType),
                                            icon: const PhosphorIcon(
                                              PhosphorIconsRegular.skipForward,
                                              size: 16,
                                            ),
                                            label: const Text('Skip'),
                                          ),
                                        ],
                                      ),
                                      FilledButton.tonal(
                                        onPressed: () =>
                                            _logCare(schedule.actionType),
                                        child: const Text('Done'),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
                if (plant.notes?.isNotEmpty == true) ...[
                  const SizedBox(height: 18),
                  Text('Notes', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Card(
                    color: scheme.surfaceContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(plant.notes!, style: theme.textTheme.bodyMedium),
                    ),
                  ),
                ],
                const SizedBox(height: 26),
                BouncyPress(
                  onTap: () {
                    Navigator.of(context).push(
                      LeafPageRoute(
                        builder: (_) => HealthScreen(plantId: plant.id),
                      ),
                    );
                  },
                  child: Card(
                    color: scheme.surfaceContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: LeafColors.sage.withValues(alpha: 0.28),
                            ),
                            child: Center(
                              child: LeafIcons.duotone(
                                PhosphorIconsDuotone.leaf,
                                size: 20,
                                primaryColor: scheme.primary,
                                secondaryColor: LeafColors.sage,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Health history',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  'Track health scores and trends over time',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PhosphorIcon(
                            PhosphorIconsRegular.caretRight,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                BouncyPress(
                  onTap: () {
                    Navigator.of(context).push(
                      LeafPageRoute(
                        builder: (_) => FertilizerScreen(plantId: plant.id),
                      ),
                    );
                  },
                  child: Card(
                    color: scheme.surfaceContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: LeafColors.sage.withValues(alpha: 0.28),
                            ),
                            child: Center(
                              child: LeafIcons.duotone(
                                PhosphorIconsDuotone.flask,
                                size: 20,
                                primaryColor: scheme.primary,
                                secondaryColor: LeafColors.sage,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Fertilizer log',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  'Calculate dilution mixes and track feedings',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PhosphorIcon(
                            PhosphorIconsRegular.caretRight,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                BouncyPress(
                  onTap: () {
                    Navigator.of(context).push(
                      LeafPageRoute(
                        builder: (_) => LightScreen(plantId: plant.id),
                      ),
                    );
                  },
                  child: Card(
                    color: scheme.surfaceContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: LeafColors.sage.withValues(alpha: 0.28),
                            ),
                            child: Center(
                              child: LeafIcons.duotone(
                                PhosphorIconsDuotone.sun,
                                size: 20,
                                primaryColor: scheme.primary,
                                secondaryColor: LeafColors.sage,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Light log',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  'Log daily light hours and track adequacy',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PhosphorIcon(
                            PhosphorIconsRegular.caretRight,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                BouncyPress(
                  onTap: () {
                    Navigator.of(context).push(
                      LeafPageRoute(
                        builder: (_) => PestScreen(plantId: plant.id),
                      ),
                    );
                  },
                  child: Card(
                    color: scheme.surfaceContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: LeafColors.sage.withValues(alpha: 0.28),
                            ),
                            child: Center(
                              child: PhosphorIcon(
                                PhosphorIconsFill.warningCircle,
                                size: 20,
                                color: scheme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pests & disease',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  'Track incidents, treatments, and recovery',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PhosphorIcon(
                            PhosphorIconsRegular.caretRight,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                BouncyPress(
                  onTap: () {
                    Navigator.of(context).push(
                      LeafPageRoute(
                        builder: (_) => PropagationScreen(plantId: plant.id),
                      ),
                    );
                  },
                  child: Card(
                    color: scheme.surfaceContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: LeafColors.sage.withValues(alpha: 0.28),
                            ),
                            child: Center(
                              child: LeafIcons.duotone(
                                PhosphorIconsDuotone.plant,
                                size: 20,
                                primaryColor: scheme.primary,
                                secondaryColor: LeafColors.sage,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Propagations',
                                  style: theme.textTheme.titleMedium,
                                ),
                                Text(
                                  'Track cuttings, divisions, and rooting progress',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PhosphorIcon(
                            PhosphorIconsRegular.caretRight,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Row(
                  children: [
                    Expanded(
                      child: Text('Growth notes', style: theme.textTheme.titleLarge),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: _openAddGrowthSheet,
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.plus,
                        size: 16,
                      ),
                      label: const Text('Add'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (growthNotes.isEmpty)
                  Card(
                    color: scheme.surfaceContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Track height, leaf count, or milestones over time.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                else ...[
                  Card(
                    color: scheme.primaryContainer.withValues(alpha: 0.45),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Expanded(
                            child: _TrendMini(
                              label: 'Height',
                              direction: trend.heightTrend.direction,
                              detail: trend.heightTrend.delta != null
                                  ? UnitConverter.formatLengthDelta(
                                      trend.heightTrend.delta!,
                                      units,
                                    )
                                  : (trend.heightTrend.latest != null
                                      ? UnitConverter.formatLength(
                                          trend.heightTrend.latest!,
                                          units,
                                        )
                                      : '—'),
                            ),
                          ),
                          Expanded(
                            child: _TrendMini(
                              label: 'Leaves',
                              direction: trend.leafTrend.direction,
                              detail: trend.leafTrend.delta != null
                                  ? '${trend.leafTrend.delta! > 0 ? '+' : ''}${trend.leafTrend.delta!.round()}'
                                  : (trend.leafTrend.latest != null
                                      ? '${trend.leafTrend.latest!.round()}'
                                      : '—'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final n in growthNotes) ...[
                    Card(
                      color: scheme.surfaceContainer,
                      child: ListTile(
                        leading: LeafIcons.duotone(
                          PhosphorIconsDuotone.ruler,
                          size: 20,
                          primaryColor: scheme.primary,
                        ),
                        title: Text(
                          [
                            if (n.heightCm != null)
                              UnitConverter.formatLength(n.heightCm!, units),
                            if (n.leafCount != null)
                              '${n.leafCount} ${n.leafCount == 1 ? 'leaf' : 'leaves'}',
                          ].join(' · ').ifEmpty('Observation'),
                        ),
                        subtitle: Text(
                          [
                            LeafDateUtils.formatShortDate(n.recordedAt, now: now),
                            if (n.note?.isNotEmpty == true) n.note!,
                          ].join(' — '),
                        ),
                        trailing: IconButton(
                          tooltip: 'Delete growth note',
                          onPressed: () => controller.deleteGrowthNote(n.id),
                          icon: const PhosphorIcon(
                            PhosphorIconsRegular.trash,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ],
                const SizedBox(height: 26),
                Text('Care history', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                SizedBox(
                  height: 38,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _historyFilter == null,
                        onSelected: (_) => setState(() => _historyFilter = null),
                      ),
                      for (final action in CareActionType.values) ...[
                        const SizedBox(width: 8),
                        FilterChip(
                          label: Text(action.label),
                          selected: _historyFilter == action,
                          onSelected: (selected) => setState(
                            () => _historyFilter = selected ? action : null,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                if (logs.isEmpty)
                  Card(
                    color: scheme.surfaceContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        _historyFilter == null
                            ? 'No care logged for this plant yet.'
                            : 'No ${_historyFilter!.label.toLowerCase()} entries yet.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                else
                  for (final log in logs) ...[
                    Card(
                      color: scheme.surfaceContainer,
                      child: ListTile(
                        leading: LeafIcons.duotone(
                          LeafIcons.forCareAction(
                            log.actionType,
                            style: PhosphorIconsStyle.duotone,
                          ),
                          size: 20,
                          primaryColor: log.wasSkipped
                              ? scheme.onSurfaceVariant
                              : LeafIcons.tintForCareAction(
                                  log.actionType,
                                  scheme,
                                ),
                        ),
                        title: Text(
                          log.wasSkipped
                              ? 'Skipped ${log.actionType.label.toLowerCase()}'
                              : log.actionType.pastTense,
                        ),
                        subtitle: Text(
                          LeafDateUtils.relativePastLabel(
                            log.performedAt,
                            now: now,
                          ),
                        ),
                        trailing: IconButton(
                          tooltip: 'Delete log entry',
                          onPressed: () => controller.undoCareLog(log.id),
                          icon: const PhosphorIcon(
                            PhosphorIconsRegular.arrowCounterClockwise,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendMini extends StatelessWidget {
  const _TrendMini({
    required this.label,
    required this.direction,
    required this.detail,
  });

  final String label;
  final TrendDirection direction;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall),
        const SizedBox(height: 2),
        Text(detail, style: theme.textTheme.titleMedium),
        Text(direction.label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

extension on String {
  String ifEmpty(String fallback) => trim().isEmpty ? fallback : this;
}
