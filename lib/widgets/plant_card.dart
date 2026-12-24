import 'package:material_ui/material_ui.dart';
import 'phosphor_shim.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/due_status.dart';
import '../domain/models/plant_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import 'animated_primitives.dart';
import 'plant_photo.dart';

/// 2-column grid card for a user's plant with 4:3 photo, Hero transition,
/// room chip, next-water countdown, and mini animated health ring.
class PlantGridCard extends StatelessWidget {
  const PlantGridCard({
    super.key,
    required this.summary,
    required this.now,
    required this.onTap,
  });

  final PlantWithSummary summary;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final plant = summary.plant;
    final isOverdue = summary.primaryStatus == DueStatus.overdue;

    final waterText = summary.nextWaterDue != null
        ? LeafDateUtils.relativeDueLabel(summary.nextWaterDue!, now: now)
        : 'Every ${plant.waterIntervalDays}d';

    return BouncyPress(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: scheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
          side: BorderSide(
            color: isOverdue
                ? scheme.error.withValues(alpha: 0.45)
                : scheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PlantPhoto(
                    photoPath: plant.photoPath,
                    heroTag: 'plant-photo-${plant.id}',
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: scheme.surface.withValues(alpha: 0.9),
                      ),
                      child: AnimatedProgressRing(
                        progress: summary.healthScore,
                        size: 28,
                        strokeWidth: 3.5,
                        startColor: isOverdue ? scheme.error : LeafColors.sage,
                        endColor: isOverdue ? scheme.error : LeafColors.secondary,
                        child: Text(
                          '${(summary.healthScore * 100).round()}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontSize: 8.5,
                            letterSpacing: 0,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (plant.isArchived)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.surface.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Archived',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.name,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (plant.species != null && plant.species!.isNotEmpty) ...[
                    const SizedBox(height: 1),
                    Text(
                      plant.species!,
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            plant.displayRoom,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.onPrimaryContainer,
                              letterSpacing: 0.1,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      PhosphorIcon(
                        isOverdue
                            ? PhosphorIconsFill.warningCircle
                            : PhosphorIconsRegular.drop,
                        size: 14,
                        color: isOverdue
                            ? scheme.error
                            : LeafColors.secondary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          waterText,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isOverdue
                                ? scheme.error
                                : scheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Horizontal list card for the Plants directory screen.
class PlantListCard extends StatelessWidget {
  const PlantListCard({
    super.key,
    required this.summary,
    required this.now,
    required this.onTap,
  });

  final PlantWithSummary summary;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final plant = summary.plant;
    final isOverdue = summary.primaryStatus == DueStatus.overdue;

    final waterText = summary.nextWaterDue != null
        ? LeafDateUtils.relativeDueLabel(summary.nextWaterDue!, now: now)
        : 'Every ${plant.waterIntervalDays}d';

    return BouncyPress(
      onTap: onTap,
      child: Card(
        color: scheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
          side: BorderSide(
            color: isOverdue
                ? scheme.error.withValues(alpha: 0.45)
                : scheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: 68,
                height: 68,
                child: PlantPhoto(
                  photoPath: plant.photoPath,
                  heroTag: 'plant-photo-${plant.id}',
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            plant.name,
                            style: theme.textTheme.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (plant.isArchived)
                          Text(
                            'Archived',
                            style: theme.textTheme.labelSmall,
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      plant.species?.isNotEmpty == true
                          ? '${plant.species} · ${plant.displayRoom}'
                          : plant.displayRoom,
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        PhosphorIcon(
                          isOverdue
                              ? PhosphorIconsFill.warningCircle
                              : PhosphorIconsRegular.drop,
                          size: 14,
                          color: isOverdue
                              ? scheme.error
                              : LeafColors.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          waterText,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isOverdue
                                ? scheme.error
                                : scheme.onSurfaceVariant,
                          ),
                        ),
                        const Spacer(),
                        AnimatedProgressRing(
                          progress: summary.healthScore,
                          size: 28,
                          strokeWidth: 3.5,
                          startColor:
                              isOverdue ? scheme.error : LeafColors.sage,
                          endColor:
                              isOverdue ? scheme.error : LeafColors.secondary,
                        ),
                      ],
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
