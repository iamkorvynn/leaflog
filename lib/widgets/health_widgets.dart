import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/health_logic.dart';
import '../domain/models/health_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Returns a high-contrast accent pair for a given [HealthGrade].
({Color background, Color foreground, Color iconColor, Color ringStart, Color ringEnd})
    healthGradeColors(HealthGrade grade, ColorScheme scheme) {
  switch (grade) {
    case HealthGrade.thriving:
      return (
        background: scheme.secondaryContainer,
        foreground: scheme.onSecondaryContainer,
        iconColor: LeafColors.secondary,
        ringStart: LeafColors.sage,
        ringEnd: LeafColors.secondary,
      );
    case HealthGrade.healthy:
      return (
        background: scheme.primaryContainer,
        foreground: scheme.onPrimaryContainer,
        iconColor: scheme.primary,
        ringStart: LeafColors.sage,
        ringEnd: scheme.primary,
      );
    case HealthGrade.watch:
      return (
        background: scheme.tertiaryContainer,
        foreground: scheme.onTertiaryContainer,
        iconColor: scheme.onTertiaryContainer,
        ringStart: LeafColors.tertiary.withValues(alpha: 0.72),
        ringEnd: LeafColors.tertiary,
      );
    case HealthGrade.struggling:
    case HealthGrade.critical:
      return (
        background: scheme.errorContainer,
        foreground: scheme.onErrorContainer,
        iconColor: scheme.error,
        ringStart: scheme.error.withValues(alpha: 0.72),
        ringEnd: scheme.error,
      );
  }
}

/// Compact pill displaying a [HealthGrade] with matching Phosphor icon.
class HealthGradeChip extends StatelessWidget {
  const HealthGradeChip({
    super.key,
    required this.grade,
    this.compact = false,
  });

  final HealthGrade grade;
  final bool compact;

  PhosphorIconData _iconForGrade() {
    switch (grade) {
      case HealthGrade.thriving:
      case HealthGrade.healthy:
        return PhosphorIconsFill.checkCircle;
      case HealthGrade.watch:
        return PhosphorIconsRegular.clock;
      case HealthGrade.struggling:
      case HealthGrade.critical:
        return PhosphorIconsFill.warningCircle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = healthGradeColors(grade, scheme);

    return Semantics(
      label: 'Health grade: ${grade.label}. ${grade.description}',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 3 : 5,
        ),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(999),
          border: grade == HealthGrade.critical
              ? Border.all(color: scheme.error.withValues(alpha: 0.45))
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              _iconForGrade(),
              size: compact ? 13 : 15,
              color: colors.iconColor,
            ),
            SizedBox(width: compact ? 4 : 5),
            Flexible(
              child: Text(
                grade.label,
                overflow: TextOverflow.ellipsis,
                style: (compact
                        ? theme.textTheme.labelSmall
                        : theme.textTheme.labelMedium)
                    ?.copyWith(
                  color: colors.foreground,
                  letterSpacing: compact ? 0.2 : 0.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Animated line-and-dots sparkline rendering health scores chronologically.
class HealthSparkline extends StatelessWidget {
  const HealthSparkline({
    super.key,
    required this.snapshots,
    this.height = 112,
  });

  final List<HealthSnapshotRecord> snapshots;
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final chronological = HealthLogic.sortChronological(snapshots);
    final scores = chronological
        .map((s) => HealthLogic.clampScore(s.scorePercent))
        .toList();

    final summaryText = scores.isEmpty
        ? 'No health scores to chart'
        : 'Health score trend across ${scores.length} '
            '${scores.length == 1 ? 'snapshot' : 'snapshots'}, '
            'latest ${scores.last}%';

    return Semantics(
      label: summaryText,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: TweenAnimationBuilder<double>(
          key: ValueKey('${scores.length}-${scores.isEmpty ? 0 : scores.last}'),
          tween: Tween<double>(begin: reduce ? 1.0 : 0.0, end: 1.0),
          duration: reduce ? Duration.zero : const Duration(milliseconds: 620),
          curve: Curves.easeOutCubic,
          builder: (context, progress, _) {
            return CustomPaint(
              painter: _HealthSparklinePainter(
                scores: scores,
                progress: progress,
                lineColor: LeafColors.secondary,
                dotFillColor: scheme.surfaceContainer,
                dotStrokeColor: scheme.primary,
                latestDotColor: LeafColors.tertiary,
                guideColor: scheme.outlineVariant,
                labelColor: scheme.onSurfaceVariant,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HealthSparklinePainter extends CustomPainter {
  _HealthSparklinePainter({
    required this.scores,
    required this.progress,
    required this.lineColor,
    required this.dotFillColor,
    required this.dotStrokeColor,
    required this.latestDotColor,
    required this.guideColor,
    required this.labelColor,
  });

  final List<int> scores;
  final double progress;
  final Color lineColor;
  final Color dotFillColor;
  final Color dotStrokeColor;
  final Color latestDotColor;
  final Color guideColor;
  final Color labelColor;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 32.0;
    const rightPad = 12.0;
    const topPad = 10.0;
    const bottomPad = 12.0;
    final chartWidth = math.max(1.0, size.width - leftPad - rightPad);
    final chartHeight = math.max(1.0, size.height - topPad - bottomPad);

    double yForScore(double score) =>
        topPad + chartHeight * (1.0 - (score.clamp(0.0, 100.0) / 100.0));

    final guidePaint = Paint()
      ..color = guideColor
      ..strokeWidth = 1;

    for (final mark in const [100, 50, 0]) {
      final y = yForScore(mark.toDouble());
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(size.width - rightPad, y),
        guidePaint,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: '$mark',
          style: TextStyle(
            color: labelColor,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPad - tp.width - 6, y - tp.height / 2));
    }

    if (scores.isEmpty) return;

    final points = <Offset>[];
    if (scores.length == 1) {
      points.add(Offset(leftPad + chartWidth / 2, yForScore(scores[0].toDouble())));
    } else {
      final stepX = chartWidth / (scores.length - 1);
      for (var i = 0; i < scores.length; i++) {
        points.add(Offset(leftPad + stepX * i, yForScore(scores[i].toDouble())));
      }
    }

    // Clip horizontally for smooth left-to-right draw-in animation.
    final revealRight = leftPad + chartWidth * progress + rightPad;
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, revealRight, size.height));

    if (points.length >= 2) {
      final linePath = Path()..moveTo(points.first.dx, points.first.dy);
      for (var i = 1; i < points.length; i++) {
        linePath.lineTo(points[i].dx, points[i].dy);
      }

      final areaPath = Path.from(linePath)
        ..lineTo(points.last.dx, topPad + chartHeight)
        ..lineTo(points.first.dx, topPad + chartHeight)
        ..close();

      final areaPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            lineColor.withValues(alpha: 0.24),
            lineColor.withValues(alpha: 0.02),
          ],
        ).createShader(Rect.fromLTWH(leftPad, topPad, chartWidth, chartHeight));
      canvas.drawPath(areaPath, areaPaint);

      final linePaint = Paint()
        ..color = lineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(linePath, linePaint);
    }

    final dotFill = Paint()..color = dotFillColor;
    final dotStroke = Paint()
      ..color = dotStrokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;
    final latestFill = Paint()..color = latestDotColor;

    for (var i = 0; i < points.length; i++) {
      final isLatest = i == points.length - 1;
      final radius = isLatest ? 5.2 : 3.8;
      final p = points[i];
      if (isLatest) {
        canvas.drawCircle(p, radius + 3.0, latestFill..color = latestDotColor.withValues(alpha: 0.2));
        canvas.drawCircle(p, radius, latestFill..color = latestDotColor);
      } else {
        canvas.drawCircle(p, radius, dotFill);
        canvas.drawCircle(p, radius, dotStroke);
      }
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _HealthSparklinePainter oldDelegate) {
    if (oldDelegate.progress != progress ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.scores.length != scores.length) {
      return true;
    }
    for (var i = 0; i < scores.length; i++) {
      if (oldDelegate.scores[i] != scores[i]) return true;
    }
    return false;
  }
}

/// Card row displaying a single recorded health snapshot.
class HealthSnapshotTile extends StatelessWidget {
  const HealthSnapshotTile({
    super.key,
    required this.snapshot,
    required this.now,
    this.plantName,
    this.onDelete,
    this.onTap,
  });

  final HealthSnapshotRecord snapshot;
  final DateTime now;
  final String? plantName;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final clamped = HealthLogic.clampScore(snapshot.scorePercent);
    final grade = HealthLogic.gradeForScore(clamped);
    final colors = healthGradeColors(grade, scheme);
    final relative = LeafDateUtils.relativePastLabel(snapshot.recordedAt, now: now);
    final shortDate = LeafDateUtils.formatShortDate(snapshot.recordedAt, now: now);
    final dateLabel = relative == shortDate ? shortDate : '$relative · $shortDate';

    final content = Card(
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Row(
          children: [
            Semantics(
              label: 'Score $clamped percent',
              child: AnimatedProgressRing(
                progress: clamped / 100.0,
                size: 52,
                strokeWidth: 5,
                startColor: colors.ringStart,
                endColor: colors.ringEnd,
                child: AnimatedCounter(
                  value: clamped,
                  suffix: '%',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (plantName != null)
                        Text(
                          plantName!,
                          style: theme.textTheme.titleSmall,
                        ),
                      HealthGradeChip(grade: grade, compact: true),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dateLabel,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (snapshot.note != null && snapshot.note!.trim().isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      snapshot.note!.trim(),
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
                tooltip: 'Delete snapshot',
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
    );

    if (onTap == null) return content;
    return BouncyPress(onTap: onTap, child: content);
  }
}
