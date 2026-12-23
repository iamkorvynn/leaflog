import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/weather_logic.dart';
import '../domain/models/units.dart';
import '../domain/models/weather_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';
import 'phosphor_shim.dart';

/// Returns the duotone Phosphor icon matching a [WeatherCondition].
PhosphorIconData weatherConditionDuotoneIcon(WeatherCondition condition) {
  switch (condition) {
    case WeatherCondition.sunny:
      return PhosphorIconsDuotone.sun;
    case WeatherCondition.cloudy:
      return PhosphorIconsDuotone.cloudSun;
    case WeatherCondition.rainy:
      return PhosphorIconsDuotone.cloudRain;
    case WeatherCondition.humid:
      return PhosphorIconsDuotone.drop;
    case WeatherCondition.dry:
      return PhosphorIconsDuotone.sunHorizon;
    case WeatherCondition.cold:
      return PhosphorIconsDuotone.moon;
    case WeatherCondition.hot:
      return PhosphorIconsDuotone.fire;
    case WeatherCondition.windy:
      return PhosphorIconsDuotone.leaf;
  }
}

/// Returns high-contrast surface and accent colors for a [WeatherCondition].
({Color badgeBg, Color iconPrimary, Color iconSecondary})
    weatherConditionColors(WeatherCondition condition, ColorScheme scheme) {
  switch (condition) {
    case WeatherCondition.sunny:
    case WeatherCondition.hot:
      return (
        badgeBg: scheme.tertiaryContainer,
        iconPrimary: scheme.onTertiaryContainer,
        iconSecondary: LeafColors.tertiary,
      );
    case WeatherCondition.dry:
      return (
        badgeBg: scheme.tertiaryContainer.withValues(alpha: 0.72),
        iconPrimary: scheme.onTertiaryContainer,
        iconSecondary: LeafColors.tertiary,
      );
    case WeatherCondition.rainy:
    case WeatherCondition.humid:
      return (
        badgeBg: scheme.secondaryContainer,
        iconPrimary: scheme.primary,
        iconSecondary: LeafColors.secondary,
      );
    case WeatherCondition.cloudy:
    case WeatherCondition.cold:
    case WeatherCondition.windy:
      return (
        badgeBg: scheme.primaryContainer.withValues(alpha: 0.72),
        iconPrimary: scheme.onPrimaryContainer,
        iconSecondary: LeafColors.sage,
      );
  }
}

/// Summary card displaying 7-day averages, total rainfall, dominant condition,
/// and an animated daily rainfall mini bar chart.
class WeatherSummaryCard extends StatelessWidget {
  const WeatherSummaryCard({
    super.key,
    required this.summary,
    required this.entries,
    required this.now,
    required this.unitSystem,
  });

  final WeatherSummary summary;
  final List<WeatherEntryRecord> entries;
  final DateTime now;
  final UnitSystem unitSystem;

  List<({String dayLabel, double mm})> _buildDailyRain() {
    final totals = List<double>.filled(7, 0.0);
    for (final entry in entries) {
      final diff = LeafDateUtils.daysBetween(entry.recordedAt, now);
      if (diff >= 0 && diff < 7 && entry.rainfallMm != null && entry.rainfallMm! > 0) {
        final index = 6 - diff;
        totals[index] += entry.rainfallMm!;
      }
    }
    return [
      for (var i = 0; i < 7; i++)
        (
          dayLabel: LeafDateUtils.initialWeekday(
            LeafDateUtils.addDays(now, i - 6),
          ),
          mm: totals[i],
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dominant = summary.dominantCondition;
    final colors = dominant != null
        ? weatherConditionColors(dominant, scheme)
        : (
            badgeBg: scheme.primaryContainer.withValues(alpha: 0.6),
            iconPrimary: scheme.onPrimaryContainer,
            iconSecondary: LeafColors.sage,
          );

    final tempText = summary.avgTempC != null
        ? UnitConverter.formatTemp(summary.avgTempC!, unitSystem)
        : '—';
    final humidityText = summary.avgHumidityPct != null
        ? '${summary.avgHumidityPct!.round()}%'
        : '—';
    final rainText = _formatRain(summary.totalRainfallMm);
    final dailyRain = _buildDailyRain();

    final semanticSummary = StringBuffer('Last 7 days weather summary: ')
      ..write(
        dominant != null
            ? 'mostly ${dominant.label}, '
            : 'no entries in the past 7 days, ',
      )
      ..write('average temperature $tempText, ')
      ..write('average humidity $humidityText, ')
      ..write('total rainfall $rainText.');

    return Semantics(
      label: semanticSummary.toString(),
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
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.badgeBg,
                    ),
                    child: Center(
                      child: LeafIcons.duotone(
                        dominant != null
                            ? weatherConditionDuotoneIcon(dominant)
                            : PhosphorIconsDuotone.cloudRain,
                        size: 24,
                        primaryColor: colors.iconPrimary,
                        secondaryColor: colors.iconSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'LAST 7 DAYS',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          dominant != null
                              ? 'Mostly ${dominant.label}'
                              : 'No recent logs',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${summary.entryCount} ${summary.entryCount == 1 ? 'observation' : 'observations'} logged',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (summary.isStale)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.tertiaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PhosphorIcon(
                            PhosphorIconsRegular.clock,
                            size: 13,
                            color: scheme.onTertiaryContainer,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Stale',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.onTertiaryContainer,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _SummaryMetric(
                      icon: PhosphorIconsDuotone.thermometer,
                      label: 'Avg temp',
                      value: tempText,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _SummaryMetric(
                      icon: PhosphorIconsDuotone.drop,
                      label: 'Avg humidity',
                      value: humidityText,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _SummaryMetric(
                      icon: PhosphorIconsDuotone.cloudRain,
                      label: 'Rainfall',
                      value: rainText,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Divider(color: scheme.outlineVariant),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Daily rainfall (7d)',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    rainText,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _RainfallBarChart(dailyRain: dailyRain),
            ],
          ),
        ),
      ),
    );
  }

  static String _formatRain(double mm) {
    final fixed = mm.toStringAsFixed(1);
    final trimmed = fixed.endsWith('.0') ? fixed.substring(0, fixed.length - 2) : fixed;
    return '$trimmed mm';
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.icon,
    required this.label,
    required this.value,
  });

  final PhosphorIconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LeafIcons.duotone(
            icon,
            size: 16,
            primaryColor: scheme.primary,
            secondaryColor: LeafColors.sage,
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              color: scheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
              letterSpacing: 0.1,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _RainfallBarChart extends StatelessWidget {
  const _RainfallBarChart({required this.dailyRain});

  final List<({String dayLabel, double mm})> dailyRain;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final total = dailyRain.fold<double>(0.0, (acc, d) => acc + d.mm);

    return Semantics(
      label: total > 0
          ? 'Daily rainfall bars for the past 7 days totaling ${total.toStringAsFixed(1)} millimetres'
          : 'No rainfall recorded in the past 7 days',
      child: SizedBox(
        height: 58,
        width: double.infinity,
        child: TweenAnimationBuilder<double>(
          key: ValueKey(total.toStringAsFixed(1)),
          tween: Tween<double>(begin: reduce ? 1.0 : 0.0, end: 1.0),
          duration: reduce ? Duration.zero : const Duration(milliseconds: 520),
          curve: Curves.easeOutCubic,
          builder: (context, progress, _) {
            return CustomPaint(
              painter: _RainfallPainter(
                dailyRain: dailyRain,
                progress: progress,
                barColor: LeafColors.secondary,
                trackColor: scheme.primaryContainer.withValues(alpha: 0.55),
                labelColor: scheme.onSurfaceVariant,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _RainfallPainter extends CustomPainter {
  _RainfallPainter({
    required this.dailyRain,
    required this.progress,
    required this.barColor,
    required this.trackColor,
    required this.labelColor,
  });

  final List<({String dayLabel, double mm})> dailyRain;
  final double progress;
  final Color barColor;
  final Color trackColor;
  final Color labelColor;

  @override
  void paint(Canvas canvas, Size size) {
    const labelHeight = 16.0;
    const topPad = 4.0;
    final barAreaHeight = math.max(1.0, size.height - labelHeight - topPad);
    final slotWidth = size.width / dailyRain.length;
    final barWidth = math.min(24.0, slotWidth * 0.52);

    var maxMm = 5.0;
    for (final d in dailyRain) {
      if (d.mm > maxMm) maxMm = d.mm;
    }

    final trackPaint = Paint()..color = trackColor;
    final barPaint = Paint()..color = barColor;

    for (var i = 0; i < dailyRain.length; i++) {
      final entry = dailyRain[i];
      final cx = slotWidth * i + slotWidth / 2;
      final trackRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - barWidth / 2, topPad, barWidth, barAreaHeight),
        const Radius.circular(6),
      );
      canvas.drawRRect(trackRect, trackPaint);

      final ratio = (entry.mm / maxMm).clamp(0.0, 1.0) * progress;
      if (ratio > 0.01) {
        final barHeight = math.max(4.0, barAreaHeight * ratio);
        final barRect = RRect.fromRectAndRadius(
          Rect.fromLTWH(
            cx - barWidth / 2,
            topPad + barAreaHeight - barHeight,
            barWidth,
            barHeight,
          ),
          const Radius.circular(6),
        );
        canvas.drawRRect(barRect, barPaint);
      }

      final tp = TextPainter(
        text: TextSpan(
          text: entry.dayLabel,
          style: TextStyle(
            color: labelColor,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(cx - tp.width / 2, size.height - tp.height));
    }
  }

  @override
  bool shouldRepaint(covariant _RainfallPainter oldDelegate) {
    if (oldDelegate.progress != progress ||
        oldDelegate.barColor != barColor ||
        oldDelegate.dailyRain.length != dailyRain.length) {
      return true;
    }
    for (var i = 0; i < dailyRain.length; i++) {
      if (oldDelegate.dailyRain[i].mm != dailyRain[i].mm ||
          oldDelegate.dailyRain[i].dayLabel != dailyRain[i].dayLabel) {
        return true;
      }
    }
    return false;
  }
}

/// Animated banner showing the computed watering shift (`-2..+3` days),
/// explanation list, stale notice, and an optional Apply action button.
class AdjustmentBanner extends StatelessWidget {
  const AdjustmentBanner({
    super.key,
    required this.adjustment,
    this.onApply,
    this.applyLabel = 'Apply to watering',
  });

  final WateringAdjustment adjustment;
  final VoidCallback? onApply;
  final String applyLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final days = adjustment.days;

    final Color containerColor;
    final Color onContainerColor;
    final Color badgeBg;
    final Color badgeFg;
    final String headline;

    if (adjustment.isStale) {
      containerColor = scheme.surfaceContainerHigh;
      onContainerColor = scheme.onSurface;
      badgeBg = scheme.surfaceContainerLowest;
      badgeFg = scheme.onSurfaceVariant;
      headline = 'Forecast paused — log fresh weather';
    } else if (days > 0) {
      containerColor = scheme.secondaryContainer;
      onContainerColor = scheme.onSecondaryContainer;
      badgeBg = scheme.primary;
      badgeFg = scheme.onPrimary;
      headline = 'Delay watering by $days ${days == 1 ? 'day' : 'days'}';
    } else if (days < 0) {
      final abs = days.abs();
      containerColor = scheme.tertiaryContainer;
      onContainerColor = scheme.onTertiaryContainer;
      badgeBg = scheme.error;
      badgeFg = scheme.onError;
      headline = 'Check soil $abs ${abs == 1 ? 'day' : 'days'} sooner';
    } else {
      containerColor = scheme.primaryContainer.withValues(alpha: 0.58);
      onContainerColor = scheme.onPrimaryContainer;
      badgeBg = scheme.surfaceContainerLowest;
      badgeFg = scheme.onPrimaryContainer;
      headline = 'Keep your regular watering schedule';
    }

    final prefix = days > 0 ? '+' : '';
    final semanticLabel = 'Watering adjustment: $prefix$days days. $headline. '
        '${adjustment.reasons.join(' ')}';

    return Semantics(
      label: semanticLabel,
      child: AnimatedContainer(
        duration: reduce ? Duration.zero : const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AnimatedSwitcher(
                  duration:
                      reduce ? Duration.zero : const Duration(milliseconds: 260),
                  child: Container(
                    key: ValueKey('${adjustment.isStale}-$days'),
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedCounter(
                            value: days,
                            prefix: prefix,
                            suffix: 'd',
                            duration: const Duration(milliseconds: 360),
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: badgeFg,
                            ),
                          ),
                          Text(
                            'shift',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 9,
                              letterSpacing: 0.3,
                              color: badgeFg.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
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
                        'WATERING FORECAST',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: onContainerColor.withValues(alpha: 0.78),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        headline,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: onContainerColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final reason in adjustment.reasons) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: PhosphorIcon(
                        adjustment.isStale
                            ? PhosphorIconsRegular.clock
                            : (days > 0
                                ? PhosphorIconsFill.checkCircle
                                : (days < 0
                                    ? PhosphorIconsFill.warningCircle
                                    : PhosphorIconsRegular.info)),
                        size: 14,
                        color: onContainerColor.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        reason,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: onContainerColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (onApply != null) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onApply,
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.calendarCheck,
                    size: 18,
                  ),
                  label: Text(applyLabel),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Card row displaying a single manually logged weather entry.
class WeatherEntryTile extends StatelessWidget {
  const WeatherEntryTile({
    super.key,
    required this.entry,
    required this.now,
    required this.unitSystem,
    this.onDelete,
  });

  final WeatherEntryRecord entry;
  final DateTime now;
  final UnitSystem unitSystem;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = weatherConditionColors(entry.condition, scheme);
    final relative = LeafDateUtils.relativePastLabel(entry.recordedAt, now: now);
    final shortDate = LeafDateUtils.formatShortDate(entry.recordedAt, now: now);
    final dateLabel = relative == shortDate ? shortDate : '$relative · $shortDate';

    final details = <String>[];
    if (entry.tempC != null) {
      details.add(UnitConverter.formatTemp(entry.tempC!, unitSystem));
    }
    if (entry.humidityPct != null) {
      details.add('${entry.humidityPct}% humidity');
    }
    if (entry.rainfallMm != null) {
      final rainStr = entry.rainfallMm!.toStringAsFixed(1);
      final trimmed =
          rainStr.endsWith('.0') ? rainStr.substring(0, rainStr.length - 2) : rainStr;
      details.add('$trimmed mm rain');
    }

    final semanticText = '${entry.condition.label} on $shortDate'
        '${details.isNotEmpty ? ', ${details.join(', ')}' : ''}'
        '${entry.note != null && entry.note!.trim().isNotEmpty ? '. ${entry.note!.trim()}' : ''}';

    return Semantics(
      label: semanticText,
      child: Card(
        color: scheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.badgeBg,
                ),
                child: Center(
                  child: LeafIcons.duotone(
                    weatherConditionDuotoneIcon(entry.condition),
                    size: 22,
                    primaryColor: colors.iconPrimary,
                    secondaryColor: colors.iconSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          entry.condition.label,
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            dateLabel,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (details.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          for (final item in details)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainerLow,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: scheme.outlineVariant,
                                ),
                              ),
                              child: Text(
                                item,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurface,
                                  letterSpacing: 0.1,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                    if (entry.note != null && entry.note!.trim().isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        entry.note!.trim(),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onDelete != null)
                IconButton(
                  tooltip: 'Delete weather entry',
                  onPressed: onDelete,
                  icon: PhosphorIcon(
                    PhosphorIconsRegular.trash,
                    size: 18,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
