import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/stats_calculator.dart';
import '../theme/leaflog_colors.dart';

/// Animated 7-day care bar chart using CustomPainter with interactive tap tooltip.
class WeeklyCareChart extends StatefulWidget {
  const WeeklyCareChart({
    super.key,
    required this.buckets,
  });

  final List<DailyCareBucket> buckets;

  @override
  State<WeeklyCareChart> createState() => _WeeklyCareChartState();
}

class _WeeklyCareChartState extends State<WeeklyCareChart> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final maxCount = widget.buckets.fold<int>(
      1,
      (prev, b) => math.max(prev, b.count),
    );

    final selected = (_selectedIndex != null &&
            _selectedIndex! >= 0 &&
            _selectedIndex! < widget.buckets.length)
        ? widget.buckets[_selectedIndex!]
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (selected != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${LeafDateUtils.formatShortDate(selected.date)}: '
                '${selected.count} ${selected.count == 1 ? 'action' : 'actions'}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              'Tap a bar to inspect a day',
              style: theme.textTheme.bodySmall,
            ),
          ),
        SizedBox(
          height: 168,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: reduce ? 1.0 : 0.0, end: 1.0),
            duration: reduce ? Duration.zero : const Duration(milliseconds: 620),
            curve: Curves.easeOutCubic,
            builder: (context, progress, _) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < widget.buckets.length; i++)
                    Expanded(
                      child: _BarColumn(
                        bucket: widget.buckets[i],
                        maxCount: maxCount,
                        progress: progress,
                        isSelected: _selectedIndex == i,
                        isToday: i == widget.buckets.length - 1,
                        onTap: () => setState(() {
                          _selectedIndex = _selectedIndex == i ? null : i;
                        }),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _BarColumn extends StatelessWidget {
  const _BarColumn({
    required this.bucket,
    required this.maxCount,
    required this.progress,
    required this.isSelected,
    required this.isToday,
    required this.onTap,
  });

  final DailyCareBucket bucket;
  final int maxCount;
  final double progress;
  final bool isSelected;
  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final ratio = maxCount == 0 ? 0.0 : bucket.count / maxCount;
    const maxBarHeight = 112.0;
    final barHeight = bucket.count == 0
        ? 6.0
        : math.max(12.0, ratio * maxBarHeight * progress);

    final barColor = bucket.count == 0
        ? scheme.primaryContainer.withValues(alpha: 0.65)
        : (isSelected
            ? LeafColors.tertiary
            : (isToday ? LeafColors.secondary : LeafColors.sage));

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            bucket.count > 0 ? '${bucket.count}' : '',
            style: theme.textTheme.labelSmall?.copyWith(
              color: isSelected ? scheme.onSurface : scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: isSelected ? 26 : 22,
            height: barHeight,
            decoration: BoxDecoration(
              color: barColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            LeafDateUtils.shortWeekday(bucket.date).substring(0, 1),
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: (isToday || isSelected)
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: (isToday || isSelected)
                  ? scheme.onSurface
                  : scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
