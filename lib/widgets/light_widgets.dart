import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/light_logic.dart';
import '../domain/models/light_level.dart';
import '../domain/models/light_records.dart';
import '../domain/models/plant_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';
import 'phosphor_shim.dart';

String _fmtHours(double hours) {
  if (!hours.isFinite) return '0 h';
  if ((hours - hours.roundToDouble()).abs() < 0.05) {
    return '${hours.round()} h';
  }
  return '${hours.toStringAsFixed(1)} h';
}

/// Compact pill chip displaying a [LightAdequacy] status with accessible contrast.
class LightAdequacyChip extends StatelessWidget {
  const LightAdequacyChip({
    super.key,
    required this.adequacy,
    this.compact = false,
  });

  final LightAdequacy adequacy;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final Color bg;
    final Color fg;
    switch (adequacy) {
      case LightAdequacy.adequate:
        bg = scheme.secondaryContainer;
        fg = scheme.onSecondaryContainer;
      case LightAdequacy.tooLow:
        bg = scheme.tertiaryContainer;
        fg = scheme.onTertiaryContainer;
      case LightAdequacy.tooHigh:
        bg = scheme.errorContainer;
        fg = scheme.onErrorContainer;
      case LightAdequacy.unknown:
        bg = scheme.primaryContainer.withValues(alpha: 0.7);
        fg = scheme.onPrimaryContainer;
    }

    return Semantics(
      label: 'Light adequacy: ${adequacy.label}',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 2 : 4,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          adequacy.label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: fg,
            letterSpacing: 0.15,
          ),
        ),
      ),
    );
  }
}

/// Card row displaying a single logged light exposure entry.
class LightLogTile extends StatelessWidget {
  const LightLogTile({
    super.key,
    required this.log,
    required this.lightLevel,
    required this.now,
    this.plantName,
    this.onDelete,
    this.onTap,
  });

  final LightLogRecord log;
  final LightLevel lightLevel;
  final DateTime now;
  final String? plantName;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final adequacy = LightLogic.adequacyFor(log.hoursOfLight, lightLevel);
    final relative = LeafDateUtils.relativePastLabel(log.recordedAt, now: now);
    final shortDate = LeafDateUtils.formatShortDate(log.recordedAt, now: now);
    final dateLabel = relative == shortDate ? shortDate : '$relative · $shortDate';
    final hasLux = log.intensityLux != null;
    final hasLocation = log.location != null && log.location!.trim().isNotEmpty;
    final hasNote = log.note != null && log.note!.trim().isNotEmpty;

    final Color iconAccent;
    switch (adequacy) {
      case LightAdequacy.adequate:
        iconAccent = scheme.primary;
      case LightAdequacy.tooLow:
        iconAccent = LeafColors.tertiary;
      case LightAdequacy.tooHigh:
        iconAccent = scheme.error;
      case LightAdequacy.unknown:
        iconAccent = scheme.onSurfaceVariant;
    }

    final metadataParts = <String>[
      ?plantName,
      dateLabel,
      if (hasLocation) log.location!.trim(),
    ];

    final card = Semantics(
      container: true,
      label: '${plantName != null ? '$plantName, ' : ''}'
          '${_fmtHours(log.hoursOfLight)} of light on $shortDate, '
          '${adequacy.label}'
          '${hasLux ? ', ${log.intensityLux} lux (${LightLogic.luxCategory(log.intensityLux)})' : ''}',
      child: Card(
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
                        PhosphorIconsDuotone.sun,
                        size: 20,
                        primaryColor: iconAccent,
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
                              _fmtHours(log.hoursOfLight),
                              style: theme.textTheme.titleMedium,
                            ),
                            LightAdequacyChip(
                              adequacy: adequacy,
                              compact: true,
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          metadataParts.join(' · '),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        if (hasLux) ...[
                          const SizedBox(height: 4),
                          Text(
                            '${log.intensityLux} lx · ${LightLogic.luxCategory(log.intensityLux)}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (onDelete != null)
                    IconButton(
                      tooltip: 'Delete light log',
                      onPressed: onDelete,
                      icon: PhosphorIcon(
                        PhosphorIconsRegular.trash,
                        size: 18,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
              if (hasNote) ...[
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
      ),
    );

    if (onTap == null) return card;
    return BouncyPress(onTap: onTap, child: card);
  }
}

/// Summary card pairing an animated adequacy ring with metrics and advice.
class AdequacyRingCard extends StatelessWidget {
  const AdequacyRingCard({
    super.key,
    required this.plant,
    required this.logs,
    required this.now,
  });

  final PlantRecord plant;
  final List<LightLogRecord> logs;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final summary = LightLogic.adequacySummary(logs, plant, now: now);
    final avg7d = LightLogic.averageHours(logs, days: 7, now: now);
    final range = LightLogic.targetHoursRange(plant.lightLevel);
    final progress = (summary.percentAdequate / 100.0).clamp(0.0, 1.0);

    final Color ringStart;
    final Color ringEnd;
    switch (summary.dominantAdequacy) {
      case LightAdequacy.adequate:
        ringStart = LeafColors.sage;
        ringEnd = LeafColors.secondary;
      case LightAdequacy.tooLow:
        ringStart = LeafColors.tertiary;
        ringEnd = LeafColors.tertiary;
      case LightAdequacy.tooHigh:
        ringStart = scheme.error;
        ringEnd = scheme.error;
      case LightAdequacy.unknown:
        ringStart = scheme.outline;
        ringEnd = scheme.outline;
    }

    return Semantics(
      container: true,
      label: '${plant.name} light adequacy: '
          '${summary.percentAdequate.round()} percent adequate across '
          '${summary.totalCount} logs. '
          '${summary.adequateCount} adequate, '
          '${summary.tooLowCount} too low, '
          '${summary.tooHighCount} too high. '
          'Target range ${range.label}.',
      child: Card(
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
                  AnimatedProgressRing(
                    progress: progress,
                    size: 92,
                    strokeWidth: 9,
                    startColor: ringStart,
                    endColor: ringEnd,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedCounter(
                          value: summary.percentAdequate.round(),
                          suffix: '%',
                          style: theme.textTheme.titleLarge,
                        ),
                        Text(
                          'on target',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontSize: 9,
                            letterSpacing: 0.2,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              plant.lightLevel.label,
                              style: theme.textTheme.titleMedium,
                            ),
                            LightAdequacyChip(
                              adequacy: summary.dominantAdequacy,
                              compact: true,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Target: ${range.label} daily',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: _SmallMetric(
                                label: '7d avg',
                                valueText:
                                    avg7d != null ? _fmtHours(avg7d) : '—',
                              ),
                            ),
                            Expanded(
                              child: _SmallMetric(
                                label: 'Streak',
                                counterValue: summary.streakDays,
                                counterSuffix: 'd',
                              ),
                            ),
                            Expanded(
                              child: _SmallMetric(
                                label: 'Logs',
                                counterValue: summary.totalCount,
                                counterSuffix: '',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _CountPill(
                    label: 'Low',
                    count: summary.tooLowCount,
                    color: scheme.tertiaryContainer,
                    textColor: scheme.onTertiaryContainer,
                  ),
                  _CountPill(
                    label: 'Adequate',
                    count: summary.adequateCount,
                    color: scheme.secondaryContainer,
                    textColor: scheme.onSecondaryContainer,
                  ),
                  _CountPill(
                    label: 'High',
                    count: summary.tooHighCount,
                    color: scheme.errorContainer,
                    textColor: scheme.onErrorContainer,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PhosphorIcon(
                      PhosphorIconsRegular.sun,
                      size: 16,
                      color: scheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        LightLogic.recommendation(
                          summary.dominantAdequacy,
                          plant.lightLevel,
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SmallMetric extends StatelessWidget {
  const _SmallMetric({
    required this.label,
    this.valueText,
    this.counterValue,
    this.counterSuffix = '',
  });

  final String label;
  final String? valueText;
  final int? counterValue;
  final String counterSuffix;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 2),
        if (valueText != null)
          Text(valueText!, style: theme.textTheme.titleSmall)
        else
          AnimatedCounter(
            value: counterValue ?? 0,
            suffix: counterSuffix,
            style: theme.textTheme.titleSmall,
          ),
      ],
    );
  }
}

class _CountPill extends StatelessWidget {
  const _CountPill({
    required this.label,
    required this.count,
    required this.color,
    required this.textColor,
  });

  final String label;
  final int count;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$label: $count',
        style: theme.textTheme.labelSmall?.copyWith(
          color: textColor,
          letterSpacing: 0.15,
        ),
      ),
    );
  }
}

/// Animated weekly light-hours bar chart powered by a [CustomPainter].
class WeeklyLightBars extends StatefulWidget {
  const WeeklyLightBars({
    super.key,
    required this.buckets,
    this.targetRange,
    this.title = 'Weekly light hours',
  });

  final List<WeeklyLightBucket> buckets;
  final LightHoursRange? targetRange;
  final String title;

  @override
  State<WeeklyLightBars> createState() => _WeeklyLightBarsState();
}

class _WeeklyLightBarsState extends State<WeeklyLightBars> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final buckets = widget.buckets;

    final maxAvg = buckets.fold<double>(
      0.0,
      (prev, b) => math.max(prev, b.averageDailyHours),
    );
    final rangeMax = widget.targetRange?.maxHours ?? 0.0;
    final chartMax = math.max(
      4.0,
      (math.max(maxAvg, rangeMax) * 1.18).ceilToDouble(),
    );

    final activeIndex = (_selectedIndex != null &&
            _selectedIndex! >= 0 &&
            _selectedIndex! < buckets.length)
        ? _selectedIndex!
        : (buckets.isNotEmpty ? buckets.length - 1 : null);
    final activeBucket = activeIndex != null ? buckets[activeIndex] : null;

    final summaryDescription = buckets
        .map((b) => '${b.label}: ${b.averageDailyHours.toStringAsFixed(1)} h/day')
        .join(', ');

    return Semantics(
      container: true,
      label: '${widget.title} chart. $summaryDescription',
      child: Card(
        color: scheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(widget.title, style: theme.textTheme.titleMedium),
                  ),
                  if (widget.targetRange != null)
                    Text(
                      'Target ${widget.targetRange!.label}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        letterSpacing: 0.15,
                      ),
                    ),
                ],
              ),
              if (activeBucket != null) ...[
                const SizedBox(height: 6),
                Text(
                  activeBucket.entryCount == 0
                      ? 'Week of ${activeBucket.label} · no entries'
                      : 'Week of ${activeBucket.label} · '
                          '${_fmtHours(activeBucket.averageDailyHours)}/day avg '
                          '(${_fmtHours(activeBucket.totalHours)} total)',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 14),
              if (buckets.isEmpty)
                SizedBox(
                  height: 120,
                  child: Center(
                    child: Text(
                      'No weekly data yet.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else
                LayoutBuilder(
                  builder: (context, constraints) {
                    const chartHeight = 132.0;
                    return TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.0, end: 1.0),
                      duration: reduce
                          ? Duration.zero
                          : const Duration(milliseconds: 520),
                      curve: Curves.easeOutCubic,
                      builder: (context, progress, _) {
                        return Column(
                          children: [
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTapDown: (details) {
                                final slot =
                                    constraints.maxWidth / buckets.length;
                                final tapped = (details.localPosition.dx / slot)
                                    .floor()
                                    .clamp(0, buckets.length - 1);
                                setState(() => _selectedIndex = tapped);
                              },
                              child: SizedBox(
                                width: constraints.maxWidth,
                                height: chartHeight,
                                child: CustomPaint(
                                  painter: _WeeklyBarsPainter(
                                    buckets: buckets,
                                    maxValue: chartMax,
                                    progress: progress,
                                    selectedIndex: activeIndex,
                                    targetRange: widget.targetRange,
                                    barColor: LeafColors.secondary,
                                    selectedBarColor: scheme.primary,
                                    emptyBarColor: scheme.primaryContainer
                                        .withValues(alpha: 0.65),
                                    bandColor:
                                        LeafColors.sage.withValues(alpha: 0.18),
                                    bandLineColor:
                                        LeafColors.sage.withValues(alpha: 0.65),
                                    gridColor: scheme.outlineVariant
                                        .withValues(alpha: 0.6),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                for (var i = 0; i < buckets.length; i++)
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () =>
                                          setState(() => _selectedIndex = i),
                                      child: Text(
                                        buckets[i].label.split(' ').first,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            theme.textTheme.labelSmall?.copyWith(
                                          fontWeight: i == activeIndex
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: i == activeIndex
                                              ? scheme.onSurface
                                              : scheme.onSurfaceVariant,
                                          letterSpacing: 0.1,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeeklyBarsPainter extends CustomPainter {
  _WeeklyBarsPainter({
    required this.buckets,
    required this.maxValue,
    required this.progress,
    required this.selectedIndex,
    required this.targetRange,
    required this.barColor,
    required this.selectedBarColor,
    required this.emptyBarColor,
    required this.bandColor,
    required this.bandLineColor,
    required this.gridColor,
  });

  final List<WeeklyLightBucket> buckets;
  final double maxValue;
  final double progress;
  final int? selectedIndex;
  final LightHoursRange? targetRange;
  final Color barColor;
  final Color selectedBarColor;
  final Color emptyBarColor;
  final Color bandColor;
  final Color bandLineColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (buckets.isEmpty || maxValue <= 0) return;

    const topPad = 8.0;
    const bottomPad = 2.0;
    final usableHeight = size.height - topPad - bottomPad;

    double yFor(double hours) {
      final normalized = (hours / maxValue).clamp(0.0, 1.0);
      return topPad + usableHeight * (1.0 - normalized);
    }

    // Subtle baseline and mid grid lines
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1.0;
    canvas.drawLine(
      Offset(0, size.height - bottomPad),
      Offset(size.width, size.height - bottomPad),
      gridPaint,
    );
    canvas.drawLine(
      Offset(0, yFor(maxValue / 2)),
      Offset(size.width, yFor(maxValue / 2)),
      gridPaint,
    );

    // Optional target range shaded band
    if (targetRange != null) {
      final yTop = yFor(targetRange!.maxHours);
      final yBottom = yFor(targetRange!.minHours);
      final bandRect = Rect.fromLTRB(0, yTop, size.width, yBottom);
      canvas.drawRect(bandRect, Paint()..color = bandColor);

      final linePaint = Paint()
        ..color = bandLineColor
        ..strokeWidth = 1.0;
      canvas.drawLine(Offset(0, yTop), Offset(size.width, yTop), linePaint);
      canvas.drawLine(
        Offset(0, yBottom),
        Offset(size.width, yBottom),
        linePaint,
      );
    }

    final slotWidth = size.width / buckets.length;
    final barWidth = math.min(28.0, slotWidth * 0.56);

    for (var i = 0; i < buckets.length; i++) {
      final bucket = buckets[i];
      final centerX = slotWidth * i + slotWidth / 2;
      final baseBottom = size.height - bottomPad;

      if (bucket.averageDailyHours <= 0.001) {
        final stubRect = RRect.fromRectAndCorners(
          Rect.fromLTRB(
            centerX - barWidth / 2,
            baseBottom - 4,
            centerX + barWidth / 2,
            baseBottom,
          ),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        );
        canvas.drawRRect(stubRect, Paint()..color = emptyBarColor);
        continue;
      }

      final fullHeight = math.max(
        6.0,
        (bucket.averageDailyHours / maxValue).clamp(0.0, 1.0) * usableHeight,
      );
      final animatedHeight = fullHeight * progress;
      final rect = RRect.fromRectAndCorners(
        Rect.fromLTRB(
          centerX - barWidth / 2,
          baseBottom - animatedHeight,
          centerX + barWidth / 2,
          baseBottom,
        ),
        topLeft: const Radius.circular(8),
        topRight: const Radius.circular(8),
      );

      final paint = Paint()
        ..color = i == selectedIndex ? selectedBarColor : barColor;
      canvas.drawRRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WeeklyBarsPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.maxValue != maxValue ||
        oldDelegate.buckets != buckets ||
        oldDelegate.targetRange != targetRange;
  }
}
