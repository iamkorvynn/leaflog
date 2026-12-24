import 'package:material_ui/material_ui.dart';
import 'phosphor_shim.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/due_status.dart';
import '../domain/models/plant_records.dart';
import '../theme/leaflog_colors.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';
import 'plant_photo.dart';

/// Task row for Home and Today screens with thumbnail, specific plant+action+due
/// wording, circular animated check, and optional swipe-to-complete.
class CareTaskRow extends StatelessWidget {
  const CareTaskRow({
    super.key,
    required this.task,
    required this.now,
    required this.onComplete,
    this.onTap,
    this.enableSwipe = true,
  });

  final ScheduledTask task;
  final DateTime now;
  final VoidCallback onComplete;
  final VoidCallback? onTap;
  final bool enableSwipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isOverdue = task.status == DueStatus.overdue;
    final dueLabel = LeafDateUtils.relativeDueLabel(
      task.effectiveDueDate,
      now: now,
    );

    final card = Card(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: isOverdue
              ? scheme.error.withValues(alpha: 0.45)
              : scheme.outlineVariant,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              SizedBox(
                width: 48,
                height: 48,
                child: PlantPhoto(
                  photoPath: task.plant.photoPath,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.plant.name,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        PhosphorIcon(
                          LeafIcons.forCareAction(
                            task.schedule.actionType,
                            style: PhosphorIconsStyle.duotone,
                          ),
                          size: 15,
                          color: isOverdue
                              ? scheme.error
                              : LeafIcons.tintForCareAction(
                                  task.schedule.actionType,
                                  scheme,
                                ),
                          duotoneSecondaryColor: LeafColors.sage,
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            '${task.schedule.actionType.label} · $dueLabel',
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
              AnimatedCheckCircle(
                checked: false,
                onTap: onComplete,
                semanticLabel:
                    'Mark ${task.schedule.actionType.label} complete for ${task.plant.name}',
              ),
            ],
          ),
        ),
      ),
    );

    if (!enableSwipe) return card;

    return Dismissible(
      key: ValueKey('task-${task.schedule.id}-${task.effectiveDueDate.toIso8601String()}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onComplete();
        return false; // Let reactive stream remove the row cleanly.
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: LeafColors.secondary,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Done',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 8),
            PhosphorIcon(
              PhosphorIconsBold.checkCircle,
              color: Colors.white,
              size: 22,
            ),
          ],
        ),
      ),
      child: card,
    );
  }
}
