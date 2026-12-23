import 'package:material_ui/material_ui.dart';

import '../domain/logic/wishlist_logic.dart';
import '../domain/models/wishlist_records.dart';
import '../theme/leaflog_colors.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Priority pill, terracotta for high priority.
class WishlistPriorityChip extends StatelessWidget {
  const WishlistPriorityChip({super.key, required this.priority});

  final WishlistPriority priority;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final high = priority == WishlistPriority.high;
    return Chip(
      visualDensity: VisualDensity.compact,
      avatar: PhosphorIcon(
        PhosphorIconsRegular.sparkle,
        size: 14,
      ),
      label: Text('${priority.label} priority'),
      backgroundColor:
          high ? LeafColors.tertiary.withValues(alpha: 0.25) : null,
      labelStyle: TextStyle(color: scheme.onSurface),
    );
  }
}

/// Summary card with wanted/acquired counts and target budget.
class WishlistBudgetCard extends StatelessWidget {
  const WishlistBudgetCard({super.key, required this.summary});

  final WishlistSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.filled(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 24,
          runSpacing: 12,
          children: [
            _stat(context, summary.wantedCount, 'wanted'),
            _stat(context, summary.acquiredCount, 'acquired'),
            _stat(context, summary.highPriorityCount, 'high priority'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  WishlistLogic.formatPriceCents(summary.targetBudgetCents),
                  style: theme.textTheme.headlineSmall,
                ),
                Text('target budget', style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(BuildContext context, int value, String label) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCounter(value: value, style: theme.textTheme.headlineSmall),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

/// One wishlist row with acquired toggle and actions.
class WishlistTile extends StatelessWidget {
  const WishlistTile({
    super.key,
    required this.item,
    required this.daysOnList,
    required this.onToggleAcquired,
    required this.onEdit,
    required this.onDelete,
    required this.onAddAsPlant,
  });

  final WishlistItemRecord item;
  final int daysOnList;
  final VoidCallback onToggleAcquired;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onAddAsPlant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Semantics(
                  label: item.isAcquired
                      ? 'Mark ${item.name} as wanted again'
                      : 'Mark ${item.name} as acquired',
                  button: true,
                  child: IconButton(
                    tooltip: item.isAcquired
                        ? 'Mark as wanted again'
                        : 'Mark as acquired',
                    onPressed: onToggleAcquired,
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: PhosphorIcon(
                        item.isAcquired
                            ? PhosphorIconsFill.checkCircle
                            : PhosphorIconsRegular.plant,
                        key: ValueKey(item.isAcquired),
                        size: 24,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          decoration: item.isAcquired
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        [
                          if (item.species != null) item.species!,
                          WishlistLogic.formatPriceCents(
                              item.targetPriceCents),
                          daysOnList == 0
                              ? 'added today'
                              : '$daysOnList days on list',
                        ].join(' · '),
                        style: theme.textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Edit',
                  onPressed: onEdit,
                  icon: const PhosphorIcon(
                      PhosphorIconsRegular.pencilSimple,
                      size: 18),
                ),
                IconButton(
                  tooltip: 'Delete',
                  onPressed: onDelete,
                  icon:
                      const PhosphorIcon(PhosphorIconsRegular.trash, size: 18),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 56),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  WishlistPriorityChip(priority: item.priority),
                  if (item.isAcquired)
                    FilledButton.tonal(
                      onPressed: onAddAsPlant,
                      child: const Text('Add as plant'),
                    ),
                ],
              ),
            ),
            if (item.notes != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(56, 8, 8, 0),
                child: Text(item.notes!, style: theme.textTheme.bodySmall),
              ),
          ],
        ),
      ),
    );
  }
}
