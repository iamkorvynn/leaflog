import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/fertilizer_logic.dart';
import '../domain/models/fertilizer_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';
import 'phosphor_shim.dart';

String _fmtNum(double value, {int decimals = 1}) {
  if (!value.isFinite) return '0';
  final rounded = (value - value.roundToDouble()).abs() < 0.005;
  if (rounded) return value.round().toString();
  final fixed = value.toStringAsFixed(decimals);
  return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
}

String _fmtGrams(double grams) {
  if (!grams.isFinite || grams <= 0) return '0 g';
  if (grams < 0.1) return '${grams.toStringAsFixed(2)} g';
  return '${_fmtNum(grams, decimals: 2)} g';
}

/// Animated horizontal N / P / K nutrient bars.
///
/// Pass either percentage values ([nitrogenPct]/[phosphorusPct]/[potassiumPct])
/// or computed gram totals ([totals]). When [totals] is provided, bars show
/// estimated grams; otherwise they show percentages.
class NutrientBar extends StatelessWidget {
  const NutrientBar({
    super.key,
    this.nitrogenPct,
    this.phosphorusPct,
    this.potassiumPct,
    this.totals,
    this.compact = false,
  });

  final double? nitrogenPct;
  final double? phosphorusPct;
  final double? potassiumPct;
  final NutrientTotals? totals;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final useGrams = totals != null;

    final nVal = useGrams ? totals!.nitrogenG : (nitrogenPct ?? 0);
    final pVal = useGrams ? totals!.phosphorusG : (phosphorusPct ?? 0);
    final kVal = useGrams ? totals!.potassiumG : (potassiumPct ?? 0);

    final maxValue = math.max(
      useGrams ? 0.01 : 1.0,
      math.max(nVal, math.max(pVal, kVal)),
    );

    final semanticText = useGrams
        ? 'Estimated nutrients: Nitrogen ${_fmtGrams(nVal)}, '
            'Phosphorus ${_fmtGrams(pVal)}, Potassium ${_fmtGrams(kVal)}'
        : 'NPK ratio: Nitrogen ${_fmtNum(nVal)} percent, '
            'Phosphorus ${_fmtNum(pVal)} percent, '
            'Potassium ${_fmtNum(kVal)} percent';

    return Semantics(
      label: semanticText,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SingleNutrientRow(
            symbol: 'N',
            name: 'Nitrogen',
            ratio: (nVal / maxValue).clamp(0.0, 1.0),
            valueLabel: useGrams ? _fmtGrams(nVal) : '${_fmtNum(nVal)}%',
            color: LeafColors.secondary,
            trackColor: scheme.primaryContainer.withValues(alpha: 0.55),
            compact: compact,
          ),
          SizedBox(height: compact ? 5 : 8),
          _SingleNutrientRow(
            symbol: 'P',
            name: 'Phosphorus',
            ratio: (pVal / maxValue).clamp(0.0, 1.0),
            valueLabel: useGrams ? _fmtGrams(pVal) : '${_fmtNum(pVal)}%',
            color: LeafColors.tertiary,
            trackColor: scheme.primaryContainer.withValues(alpha: 0.55),
            compact: compact,
          ),
          SizedBox(height: compact ? 5 : 8),
          _SingleNutrientRow(
            symbol: 'K',
            name: 'Potassium',
            ratio: (kVal / maxValue).clamp(0.0, 1.0),
            valueLabel: useGrams ? _fmtGrams(kVal) : '${_fmtNum(kVal)}%',
            color: scheme.primary,
            trackColor: scheme.primaryContainer.withValues(alpha: 0.55),
            compact: compact,
          ),
        ],
      ),
    );
  }
}

class _SingleNutrientRow extends StatelessWidget {
  const _SingleNutrientRow({
    required this.symbol,
    required this.name,
    required this.ratio,
    required this.valueLabel,
    required this.color,
    required this.trackColor,
    required this.compact,
  });

  final String symbol;
  final String name;
  final double ratio;
  final String valueLabel;
  final Color color;
  final Color trackColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final barHeight = compact ? 6.0 : 8.0;

    return Row(
      children: [
        SizedBox(
          width: compact ? 18 : 22,
          child: Text(
            symbol,
            style: (compact
                    ? theme.textTheme.labelSmall
                    : theme.textTheme.labelMedium)
                ?.copyWith(
              color: scheme.onSurface,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ),
        if (!compact) ...[
          SizedBox(
            width: 82,
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: Container(
              height: barHeight,
              color: trackColor,
              alignment: Alignment.centerLeft,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(end: ratio),
                duration: reduce
                    ? Duration.zero
                    : const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
                builder: (context, animatedRatio, _) {
                  return FractionallySizedBox(
                    widthFactor: animatedRatio <= 0.001
                        ? 0.0
                        : math.max(animatedRatio, 0.03),
                    child: Container(
                      height: barHeight,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: compact ? 44 : 56,
          child: Text(
            valueLabel,
            textAlign: TextAlign.right,
            style: (compact
                    ? theme.textTheme.labelSmall
                    : theme.textTheme.labelMedium)
                ?.copyWith(
              color: scheme.onSurfaceVariant,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ],
    );
  }
}

/// Interactive card for calculating liquid fertilizer dilution doses.
class MixCalculatorCard extends StatefulWidget {
  const MixCalculatorCard({
    super.key,
    required this.recommendedStrength,
    required this.onLogMix,
    this.initialWaterLiters = 1.0,
    this.initialConcentrationMlPerL = 5.0,
  });

  final FertilizerStrength recommendedStrength;
  final ValueChanged<FertilizerMixSelection> onLogMix;
  final double initialWaterLiters;
  final double initialConcentrationMlPerL;

  @override
  State<MixCalculatorCard> createState() => _MixCalculatorCardState();
}

class _MixCalculatorCardState extends State<MixCalculatorCard> {
  static const double _minWater = 0.25;
  static const double _maxWater = 10.0;
  static const double _waterStep = 0.25;

  late double _waterLiters;
  late FertilizerStrength _strength;
  late final TextEditingController _concController;
  double _baseConcentration = 5.0;
  String? _concError;

  @override
  void initState() {
    super.initState();
    _waterLiters = widget.initialWaterLiters.clamp(_minWater, _maxWater);
    _strength = widget.recommendedStrength;
    _baseConcentration = widget.initialConcentrationMlPerL > 0
        ? widget.initialConcentrationMlPerL
        : 5.0;
    _concController = TextEditingController(
      text: _fmtNum(_baseConcentration, decimals: 2),
    );
  }

  @override
  void dispose() {
    _concController.dispose();
    super.dispose();
  }

  void _stepWater(double delta) {
    final next = ((_waterLiters + delta) * 4).round() / 4.0;
    setState(() {
      _waterLiters = next.clamp(_minWater, _maxWater);
    });
  }

  void _onConcentrationChanged(String raw) {
    final trimmed = raw.trim().replaceAll(',', '.');
    if (trimmed.isEmpty) {
      setState(() {
        _baseConcentration = 0;
        _concError = 'Enter a concentration greater than 0 mL/L.';
      });
      return;
    }
    final parsed = double.tryParse(trimmed);
    final errors = FertilizerLogic.validateMix(
      concentrationMlPerL: parsed,
      requireProductName: false,
    );
    setState(() {
      if (errors.containsKey('concentrationMlPerL')) {
        _baseConcentration = 0;
        _concError = errors['concentrationMlPerL'];
      } else {
        _baseConcentration = parsed!;
        _concError = null;
      }
    });
  }

  void _submitMix() {
    if (_concError != null || _baseConcentration <= 0) {
      setState(() {
        _concError ??= 'Enter a concentration greater than 0 mL/L.';
      });
      return;
    }
    final dose = FertilizerLogic.doseMl(
      _baseConcentration,
      _waterLiters,
      _strength,
    );
    final effectiveConc = _baseConcentration * _strength.multiplier;
    widget.onLogMix(
      FertilizerMixSelection(
        waterLiters: _waterLiters,
        baseConcentrationMlPerL: _baseConcentration,
        effectiveConcentrationMlPerL: effectiveConc,
        volumeMl: _waterLiters * 1000.0,
        doseMl: dose,
        strength: _strength,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final dose = FertilizerLogic.doseMl(
      _baseConcentration,
      _waterLiters,
      _strength,
    );
    final effectiveConc = _baseConcentration * _strength.multiplier;
    final canLog = _concError == null && _baseConcentration > 0;

    return Card(
      color: scheme.surfaceContainer,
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
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LeafColors.sage.withValues(alpha: 0.3),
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
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Mix calculator', style: theme.textTheme.titleMedium),
                      Text(
                        'Scale your bottle rate to any watering can',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Animated dose readout banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.52),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 8,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CONCENTRATE DOSE',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onPrimaryContainer
                              .withValues(alpha: 0.78),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Semantics(
                        label:
                            'Concentrate dose ${_fmtNum(dose, decimals: 2)} milliliters for ${_fmtNum(_waterLiters, decimals: 2)} liters of water',
                        liveRegion: true,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(end: dose),
                          duration: reduce
                              ? Duration.zero
                              : const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, _) {
                            return Text(
                              '${_fmtNum(value, decimals: 2)} mL',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: scheme.onPrimaryContainer,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'in ${_fmtNum(_waterLiters, decimals: 2)} L water',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${_fmtNum(effectiveConc, decimals: 2)} mL/L · ${_strength.multiplierLabel}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onPrimaryContainer
                              .withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Water liters stepper + slider
            Row(
              children: [
                Expanded(
                  child: Text('Water volume', style: theme.textTheme.titleSmall),
                ),
                Semantics(
                  button: true,
                  label: 'Decrease water volume',
                  child: BouncyPress(
                    onTap: _waterLiters > _minWater
                        ? () => _stepWater(-_waterStep)
                        : null,
                    child: IconButton.outlined(
                      tooltip: 'Decrease water',
                      visualDensity: VisualDensity.compact,
                      onPressed: _waterLiters > _minWater
                          ? () => _stepWater(-_waterStep)
                          : null,
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.minus,
                        size: 16,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 68,
                  child: Text(
                    '${_fmtNum(_waterLiters, decimals: 2)} L',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                Semantics(
                  button: true,
                  label: 'Increase water volume',
                  child: BouncyPress(
                    onTap: _waterLiters < _maxWater
                        ? () => _stepWater(_waterStep)
                        : null,
                    child: IconButton.outlined(
                      tooltip: 'Increase water',
                      visualDensity: VisualDensity.compact,
                      onPressed: _waterLiters < _maxWater
                          ? () => _stepWater(_waterStep)
                          : null,
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.plus,
                        size: 16,
                      ),
                    ),
                  ),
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
                value: _waterLiters,
                min: _minWater,
                max: _maxWater,
                divisions: ((_maxWater - _minWater) / _waterStep).round(),
                label: '${_fmtNum(_waterLiters, decimals: 2)} L',
                semanticFormatterCallback: (value) =>
                    '${_fmtNum(value, decimals: 2)} liters',
                onChanged: (value) {
                  setState(() {
                    _waterLiters = (value * 4).round() / 4.0;
                  });
                },
              ),
            ),
            const SizedBox(height: 8),
            // Base concentration field
            TextField(
              controller: _concController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Label concentration (mL per L)',
                hintText: 'e.g. 5',
                suffixText: 'mL/L',
                errorText: _concError,
              ),
              onChanged: _onConcentrationChanged,
            ),
            const SizedBox(height: 16),
            // Strength chips
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                Text('Strength', style: theme.textTheme.titleSmall),
                Text(
                  'Seasonal suggestion: ${widget.recommendedStrength.label}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final preset in FertilizerStrength.values)
                  ChoiceChip(
                    selected: _strength == preset,
                    label: Text('${preset.label} (${preset.multiplierLabel})'),
                    onSelected: (_) {
                      setState(() => _strength = preset);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: BouncyPress(
                onTap: canLog ? _submitMix : null,
                child: FilledButton.icon(
                  onPressed: canLog ? _submitMix : null,
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.plus,
                    size: 18,
                  ),
                  label: const Text('Log this mix'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Card row displaying a logged fertilizer application.
class FertilizerLogTile extends StatelessWidget {
  const FertilizerLogTile({
    super.key,
    required this.log,
    required this.now,
    this.plantName,
    this.onDelete,
    this.onTap,
  });

  final FertilizerLogRecord log;
  final DateTime now;
  final String? plantName;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final relative = LeafDateUtils.relativePastLabel(log.appliedAt, now: now);
    final shortDate = LeafDateUtils.formatShortDate(log.appliedAt, now: now);
    final dateLabel = relative == shortDate ? shortDate : '$relative · $shortDate';
    final concUsed = FertilizerLogic.concentrateMl(
      log.volumeMl,
      log.concentrationMlPerL,
    );
    final totals = FertilizerLogic.totalNutrients(log);

    final card = Card(
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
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
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            log.productName,
                            style: theme.textTheme.titleSmall,
                          ),
                          if (log.npkLabel != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.primaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                'NPK ${log.npkLabel}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onPrimaryContainer,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        [
                          ?plantName,
                          dateLabel,
                        ].join(' · '),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_fmtNum(log.volumeMl)} mL mix · '
                        '${_fmtNum(log.concentrationMlPerL, decimals: 2)} mL/L '
                        '(${_fmtNum(concUsed, decimals: 2)} mL dose)',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                if (onDelete != null)
                  IconButton(
                    tooltip: 'Delete fertilizer log',
                    onPressed: onDelete,
                    icon: PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      size: 18,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            if (log.hasNpk) ...[
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: NutrientBar(
                  totals: totals,
                  compact: true,
                ),
              ),
            ],
            if (log.note != null && log.note!.trim().isNotEmpty) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  log.note!.trim(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (onTap == null) return card;
    return BouncyPress(onTap: onTap, child: card);
  }
}
