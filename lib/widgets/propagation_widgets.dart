import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/propagation_logic.dart';
import '../domain/models/propagation_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Returns semantic palette colors for a given [PropagationStatus].
({
  Color background,
  Color foreground,
  Color iconColor,
  Color ringStart,
  Color ringEnd,
}) propagationStatusColors(PropagationStatus status, ColorScheme scheme) {
  switch (status) {
    case PropagationStatus.started:
      return (
        background: scheme.primaryContainer,
        foreground: scheme.onPrimaryContainer,
        iconColor: scheme.primary,
        ringStart: LeafColors.sage,
        ringEnd: scheme.primary,
      );
    case PropagationStatus.rooting:
      return (
        background: scheme.tertiaryContainer,
        foreground: scheme.onTertiaryContainer,
        iconColor: scheme.onTertiaryContainer,
        ringStart: LeafColors.sage,
        ringEnd: LeafColors.tertiary,
      );
    case PropagationStatus.rooted:
      return (
        background: scheme.secondaryContainer,
        foreground: scheme.onSecondaryContainer,
        iconColor: LeafColors.secondary,
        ringStart: LeafColors.sage,
        ringEnd: LeafColors.secondary,
      );
    case PropagationStatus.potted:
      return (
        background: scheme.secondaryContainer,
        foreground: scheme.onSecondaryContainer,
        iconColor: scheme.primary,
        ringStart: LeafColors.secondary,
        ringEnd: scheme.primary,
      );
    case PropagationStatus.failed:
      return (
        background: scheme.errorContainer,
        foreground: scheme.onErrorContainer,
        iconColor: scheme.error,
        ringStart: scheme.error.withValues(alpha: 0.7),
        ringEnd: scheme.error,
      );
  }
}

/// Phosphor icon representing each [PropagationMethod].
PhosphorIconData propagationMethodIcon(PropagationMethod method) {
  switch (method) {
    case PropagationMethod.water:
      return PhosphorIconsRegular.drop;
    case PropagationMethod.soil:
      return PhosphorIconsRegular.pottedPlant;
    case PropagationMethod.division:
      return PhosphorIconsRegular.scissors;
    case PropagationMethod.leafCutting:
      return PhosphorIconsRegular.leaf;
    case PropagationMethod.stemCutting:
      return PhosphorIconsRegular.plant;
    case PropagationMethod.airLayering:
      return PhosphorIconsRegular.sparkle;
  }
}

/// Phosphor icon representing each [PropagationStatus].
PhosphorIconData propagationStatusIcon(PropagationStatus status) {
  switch (status) {
    case PropagationStatus.started:
      return PhosphorIconsRegular.clock;
    case PropagationStatus.rooting:
      return PhosphorIconsRegular.plant;
    case PropagationStatus.rooted:
      return PhosphorIconsFill.checkCircle;
    case PropagationStatus.potted:
      return PhosphorIconsFill.pottedPlant;
    case PropagationStatus.failed:
      return PhosphorIconsFill.warningCircle;
  }
}

/// Compact pill displaying a [PropagationMethod] with matching Phosphor icon.
class PropagationMethodChip extends StatelessWidget {
  const PropagationMethodChip({
    super.key,
    required this.method,
    this.compact = false,
  });

  final PropagationMethod method;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      label: 'Method: ${method.label}',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 3 : 5,
        ),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PhosphorIcon(
              propagationMethodIcon(method),
              size: compact ? 12 : 14,
              color: scheme.primary,
            ),
            SizedBox(width: compact ? 4 : 5),
            Flexible(
              child: Text(
                method.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (compact
                        ? theme.textTheme.labelSmall
                        : theme.textTheme.labelMedium)
                    ?.copyWith(
                  color: scheme.onSurface,
                  letterSpacing: compact ? 0.15 : 0.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact pill displaying a [PropagationStatus] with matching Phosphor icon.
class PropagationStatusChip extends StatelessWidget {
  const PropagationStatusChip({
    super.key,
    required this.status,
    this.compact = false,
  });

  final PropagationStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = propagationStatusColors(status, scheme);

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
              propagationStatusIcon(status),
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
                  letterSpacing: compact ? 0.15 : 0.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Animated lifecycle stepper visualizing Started → Rooting → Rooted → Potted,
/// or a distinct indicator when a propagation has failed.
class PropagationStatusStepper extends StatelessWidget {
  const PropagationStatusStepper({
    super.key,
    required this.status,
  });

  final PropagationStatus status;

  static const _steps = <PropagationStatus>[
    PropagationStatus.started,
    PropagationStatus.rooting,
    PropagationStatus.rooted,
    PropagationStatus.potted,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final duration = reduce ? Duration.zero : const Duration(milliseconds: 280);

    if (status == PropagationStatus.failed) {
      return Semantics(
        label: 'Propagation status: Failed. Did not root.',
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: scheme.errorContainer,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.error.withValues(alpha: 0.35)),
          ),
          child: Row(
            children: [
              PhosphorIcon(
                PhosphorIconsFill.warningCircle,
                size: 20,
                color: scheme.error,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'This propagation failed to root. You can still reopen a stage below if signs of growth appear.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onErrorContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final currentIndex = _steps.indexOf(status);

    return Semantics(
      label:
          'Propagation progress: stage ${currentIndex + 1} of ${_steps.length}, ${status.label}',
      child: Column(
        children: [
          Row(
            children: [
              for (var i = 0; i < _steps.length; i++) ...[
                if (i > 0)
                  Expanded(
                    child: AnimatedContainer(
                      duration: duration,
                      curve: Curves.easeOutCubic,
                      height: 3,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: i <= currentIndex
                            ? LeafColors.secondary
                            : scheme.outlineVariant,
                      ),
                    ),
                  ),
                AnimatedContainer(
                  duration: duration,
                  curve: Curves.easeOutCubic,
                  width: i == currentIndex ? 30 : 24,
                  height: i == currentIndex ? 30 : 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i <= currentIndex
                        ? (i == currentIndex
                            ? scheme.primary
                            : LeafColors.secondary)
                        : scheme.surface,
                    border: Border.all(
                      color: i <= currentIndex
                          ? (i == currentIndex
                              ? scheme.primary
                              : LeafColors.secondary)
                          : scheme.outline,
                      width: 1.8,
                    ),
                  ),
                  child: Center(
                    child: i < currentIndex
                        ? PhosphorIcon(
                            PhosphorIconsBold.check,
                            size: 13,
                            color: scheme.onPrimary,
                          )
                        : i == currentIndex
                            ? Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: scheme.onPrimary,
                                ),
                              )
                            : Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: scheme.outline,
                                ),
                              ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (var i = 0; i < _steps.length; i++)
                Expanded(
                  child: Text(
                    _steps[i].label,
                    textAlign: i == 0
                        ? TextAlign.start
                        : (i == _steps.length - 1
                            ? TextAlign.end
                            : TextAlign.center),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: i == currentIndex
                          ? scheme.primary
                          : (i < currentIndex
                              ? scheme.onSurface
                              : scheme.onSurfaceVariant),
                      fontWeight: i == currentIndex
                          ? FontWeight.w700
                          : FontWeight.w500,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Card row displaying a single propagation with animated progress ring,
/// progress bar, method/status chips, milestone hint, and delete button.
class PropagationTile extends StatelessWidget {
  const PropagationTile({
    super.key,
    required this.propagation,
    required this.now,
    this.parentPlantName,
    this.onTap,
    this.onDelete,
  });

  final PropagationRecord propagation;
  final DateTime now;
  final String? parentPlantName;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final progress = PropagationLogic.statusProgress(propagation.status);
    final percent = (progress * 100).round();
    final elapsed = PropagationLogic.daysSinceStart(propagation, now: now);
    final expected = PropagationLogic.expectedRootingDays(propagation.method);
    final overdue = PropagationLogic.isOverdueToRoot(propagation, now: now);
    final milestone = PropagationLogic.nextMilestone(propagation, now: now);
    final colors = propagationStatusColors(propagation.status, scheme);

    final Color ringStart;
    final Color ringEnd;
    if (overdue) {
      ringStart = scheme.error.withValues(alpha: 0.7);
      ringEnd = scheme.error;
    } else {
      ringStart = colors.ringStart;
      ringEnd = colors.ringEnd;
    }

    final title = (parentPlantName != null && parentPlantName!.trim().isNotEmpty)
        ? parentPlantName!.trim()
        : 'Standalone ${propagation.method.label.toLowerCase()}';

    final timingLabel = propagation.status.isActive
        ? (elapsed == 0
            ? 'Started today · ~$expected d expected'
            : 'Day $elapsed of ~$expected d')
        : (elapsed == 0
            ? 'Started today'
            : 'Started $elapsed ${elapsed == 1 ? 'day' : 'days'} ago');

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
              label: propagation.status == PropagationStatus.failed
                  ? 'Propagation failed'
                  : 'Lifecycle progress $percent percent',
              child: AnimatedProgressRing(
                progress: progress,
                size: 52,
                strokeWidth: 5,
                trackColor: scheme.outlineVariant.withValues(alpha: 0.65),
                startColor: ringStart,
                endColor: ringEnd,
                child: propagation.status == PropagationStatus.potted
                    ? const PhosphorIcon(
                        PhosphorIconsFill.pottedPlant,
                        size: 20,
                        color: LeafColors.secondary,
                      )
                    : propagation.status == PropagationStatus.failed
                        ? PhosphorIcon(
                            PhosphorIconsFill.warningCircle,
                            size: 20,
                            color: scheme.error,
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
                    title,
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
                      PropagationMethodChip(
                        method: propagation.method,
                        compact: true,
                      ),
                      PropagationStatusChip(
                        status: propagation.status,
                        compact: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: SizedBox(
                      height: 5,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: reduce ? progress : 0.0,
                          end: progress,
                        ),
                        duration: reduce
                            ? Duration.zero
                            : const Duration(milliseconds: 480),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, _) {
                          return LinearProgressIndicator(
                            value: value,
                            backgroundColor:
                                scheme.outlineVariant.withValues(alpha: 0.65),
                            color: ringEnd,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    timingLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PhosphorIcon(
                        overdue
                            ? PhosphorIconsFill.warningCircle
                            : (propagation.status == PropagationStatus.potted ||
                                    propagation.status ==
                                        PropagationStatus.rooted)
                                ? PhosphorIconsFill.checkCircle
                                : PhosphorIconsRegular.clock,
                        size: 13,
                        color: overdue
                            ? scheme.error
                            : (propagation.status.isSuccessful
                                ? LeafColors.secondary
                                : scheme.onSurfaceVariant),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          milestone,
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
                  if (propagation.status == PropagationStatus.rooted &&
                      propagation.rootedAt != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      'Rooted ${LeafDateUtils.formatShortDate(propagation.rootedAt!, now: now)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: LeafColors.secondary,
                        letterSpacing: 0.1,
                      ),
                    ),
                  ],
                  if (propagation.note != null &&
                      propagation.note!.trim().isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Text(
                      propagation.note!.trim(),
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
                tooltip: 'Delete propagation',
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
          '$title, ${propagation.method.label}, ${propagation.status.label}. Tap for details and status actions.',
      child: BouncyPress(onTap: onTap, child: content),
    );
  }
}
