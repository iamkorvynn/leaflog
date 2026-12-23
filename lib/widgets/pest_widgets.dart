import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/pest_logic.dart';
import '../domain/models/pest_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';
import 'phosphor_shim.dart';

/// Returns semantic palette colors for a given [PestSeverity].
({Color background, Color foreground, Color iconColor}) pestSeverityColors(
  PestSeverity severity,
  ColorScheme scheme,
) {
  switch (severity) {
    case PestSeverity.low:
      return (
        background: scheme.secondaryContainer,
        foreground: scheme.onSecondaryContainer,
        iconColor: LeafColors.secondary,
      );
    case PestSeverity.moderate:
      return (
        background: scheme.primaryContainer,
        foreground: scheme.onPrimaryContainer,
        iconColor: scheme.primary,
      );
    case PestSeverity.high:
      return (
        background: scheme.tertiaryContainer,
        foreground: scheme.onTertiaryContainer,
        iconColor: scheme.onTertiaryContainer,
      );
    case PestSeverity.critical:
      return (
        background: scheme.errorContainer,
        foreground: scheme.onErrorContainer,
        iconColor: scheme.error,
      );
  }
}

/// Returns semantic palette colors for a given [PestStatus].
({Color background, Color foreground, Color iconColor}) pestStatusColors(
  PestStatus status,
  ColorScheme scheme,
) {
  switch (status) {
    case PestStatus.active:
      return (
        background: scheme.errorContainer,
        foreground: scheme.onErrorContainer,
        iconColor: scheme.error,
      );
    case PestStatus.treating:
      return (
        background: scheme.tertiaryContainer,
        foreground: scheme.onTertiaryContainer,
        iconColor: scheme.onTertiaryContainer,
      );
    case PestStatus.monitoring:
      return (
        background: scheme.primaryContainer,
        foreground: scheme.onPrimaryContainer,
        iconColor: scheme.primary,
      );
    case PestStatus.resolved:
      return (
        background: scheme.secondaryContainer,
        foreground: scheme.onSecondaryContainer,
        iconColor: LeafColors.secondary,
      );
  }
}

/// Compact pill displaying a [PestSeverity] with matching Phosphor icon.
class PestSeverityChip extends StatelessWidget {
  const PestSeverityChip({
    super.key,
    required this.severity,
    this.compact = false,
  });

  final PestSeverity severity;
  final bool compact;

  PhosphorIconData _icon() {
    switch (severity) {
      case PestSeverity.low:
        return PhosphorIconsRegular.leaf;
      case PestSeverity.moderate:
        return PhosphorIconsRegular.clock;
      case PestSeverity.high:
      case PestSeverity.critical:
        return PhosphorIconsFill.warningCircle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = pestSeverityColors(severity, scheme);

    return Semantics(
      label: 'Severity: ${severity.label}',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 3 : 5,
        ),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(999),
          border: severity == PestSeverity.critical
              ? Border.all(color: scheme.error.withValues(alpha: 0.45))
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              _icon(),
              size: compact ? 12 : 14,
              color: colors.iconColor,
            ),
            SizedBox(width: compact ? 4 : 5),
            Flexible(
              child: Text(
                severity.label,
                maxLines: 1,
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

/// Compact pill displaying a [PestStatus] with matching Phosphor icon.
class PestStatusChip extends StatelessWidget {
  const PestStatusChip({
    super.key,
    required this.status,
    this.compact = false,
  });

  final PestStatus status;
  final bool compact;

  PhosphorIconData _icon() {
    switch (status) {
      case PestStatus.active:
        return PhosphorIconsFill.warningCircle;
      case PestStatus.treating:
        return PhosphorIconsRegular.sprayBottle;
      case PestStatus.monitoring:
        return PhosphorIconsRegular.clock;
      case PestStatus.resolved:
        return PhosphorIconsFill.checkCircle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = pestStatusColors(status, scheme);

    return Semantics(
      label: 'Status: ${status.label}',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 3 : 5,
        ),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              _icon(),
              size: compact ? 12 : 14,
              color: colors.iconColor,
            ),
            SizedBox(width: compact ? 4 : 5),
            Flexible(
              child: Text(
                status.label,
                maxLines: 1,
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

/// Card row displaying a single pest or disease incident with severity, status,
/// recovery ring, treatment cadence status, and quick delete action.
class PestIncidentTile extends StatelessWidget {
  const PestIncidentTile({
    super.key,
    required this.incident,
    required this.treatments,
    required this.now,
    this.plantName,
    this.onTap,
    this.onDelete,
  });

  final PestIncidentRecord incident;
  final List<PestTreatmentRecord> treatments;
  final DateTime now;
  final String? plantName;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final progress = PestLogic.recoveryProgress(
      incident,
      treatments: treatments,
    );
    final percent = (progress * 100).round();
    final openDays = PestLogic.daysOpen(incident, now: now);
    final matchingTreatments = PestLogic.treatmentsForIncident(
      treatments,
      incident.id,
    );
    final nextDue = PestLogic.nextTreatmentDue(incident, matchingTreatments);
    final overdue = PestLogic.isOverdueForTreatment(
      incident,
      matchingTreatments,
      now: now,
    );

    final Color ringStart;
    final Color ringEnd;
    if (incident.status.isResolved) {
      ringStart = LeafColors.sage;
      ringEnd = LeafColors.secondary;
    } else if (overdue || incident.severity == PestSeverity.critical) {
      ringStart = scheme.error.withValues(alpha: 0.7);
      ringEnd = scheme.error;
    } else if (incident.status == PestStatus.treating ||
        incident.severity == PestSeverity.high) {
      ringStart = LeafColors.tertiary.withValues(alpha: 0.75);
      ringEnd = LeafColors.tertiary;
    } else {
      ringStart = LeafColors.sage;
      ringEnd = scheme.primary;
    }

    final durationLabel = incident.status.isResolved
        ? (openDays == 0
            ? 'Resolved same day'
            : 'Resolved in $openDays ${openDays == 1 ? 'day' : 'days'}')
        : (openDays == 0
            ? 'Detected today'
            : 'Open $openDays ${openDays == 1 ? 'day' : 'days'}');

    final treatmentCountLabel = matchingTreatments.length == 1
        ? '1 treatment'
        : '${matchingTreatments.length} treatments';

    final content = Card(
      color: scheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              label: 'Recovery progress $percent percent',
              child: AnimatedProgressRing(
                progress: progress,
                size: 52,
                strokeWidth: 5,
                startColor: ringStart,
                endColor: ringEnd,
                child: incident.status.isResolved
                    ? const PhosphorIcon(
                        PhosphorIconsFill.checkCircle,
                        size: 20,
                        color: LeafColors.secondary,
                      )
                    : AnimatedCounter(
                        value: percent,
                        suffix: '%',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0,
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    incident.pestName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 5),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      PestSeverityChip(severity: incident.severity, compact: true),
                      PestStatusChip(status: incident.status, compact: true),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    [
                      ?plantName,
                      durationLabel,
                      treatmentCountLabel,
                    ].join(' · '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (nextDue != null) ...[
                    const SizedBox(height: 5),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PhosphorIcon(
                          overdue
                              ? PhosphorIconsFill.warningCircle
                              : PhosphorIconsRegular.clock,
                          size: 13,
                          color: overdue
                              ? scheme.error
                              : scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            overdue
                                ? 'Treatment overdue · ${LeafDateUtils.relativeDueLabel(nextDue, now: now)}'
                                : 'Next treatment: ${LeafDateUtils.relativeDueLabel(nextDue, now: now)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: overdue
                                  ? scheme.error
                                  : scheme.onSurfaceVariant,
                              letterSpacing: 0.1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (incident.note != null && incident.note!.trim().isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Text(
                      incident.note!.trim(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (onDelete != null)
              IconButton(
                tooltip: 'Delete incident',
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
    return Semantics(
      button: true,
      label:
          '${incident.pestName}, ${incident.severity.label} severity, ${incident.status.label}. Tap for details and treatments.',
      child: BouncyPress(onTap: onTap, child: content),
    );
  }
}

/// Compact card row displaying a logged treatment entry for a pest incident.
class PestTreatmentTile extends StatelessWidget {
  const PestTreatmentTile({
    super.key,
    required this.treatment,
    required this.now,
    this.onDelete,
  });

  final PestTreatmentRecord treatment;
  final DateTime now;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final relative = LeafDateUtils.relativePastLabel(
      treatment.treatedAt,
      now: now,
    );
    final shortDate = LeafDateUtils.formatShortDate(
      treatment.treatedAt,
      now: now,
    );
    final dateLabel = relative == shortDate ? shortDate : '$relative · $shortDate';

    return Card(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: LeafColors.sage.withValues(alpha: 0.25),
              ),
              child: Center(
                child: LeafIcons.duotone(
                  PhosphorIconsDuotone.sprayBottle,
                  size: 18,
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
                  Text(
                    treatment.treatment,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    dateLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (treatment.note != null &&
                      treatment.note!.trim().isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      treatment.note!.trim(),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (onDelete != null)
              IconButton(
                tooltip: 'Delete treatment',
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
  }
}
