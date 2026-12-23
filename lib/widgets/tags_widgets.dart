import 'package:material_ui/material_ui.dart';

import '../domain/models/tags_records.dart';
import '../theme/leaflog_colors.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Small pill showing one tag, optionally removable.
class TagChip extends StatelessWidget {
  const TagChip({super.key, required this.tag, this.onRemove, this.onTap});

  final String tag;
  final VoidCallback? onRemove;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Tag $tag',
      button: onTap != null,
      child: InputChip(
        avatar: const PhosphorIcon(PhosphorIconsRegular.leaf, size: 14),
        label: Text(tag),
        onPressed: onTap,
        onDeleted: onRemove,
        deleteIcon: onRemove == null
            ? null
            : const PhosphorIcon(PhosphorIconsRegular.x, size: 14),
        backgroundColor: scheme.primaryContainer,
        labelStyle: TextStyle(color: scheme.onPrimaryContainer),
      ),
    );
  }
}

/// Row summarizing one tag collection.
class TagSummaryTile extends StatelessWidget {
  const TagSummaryTile({
    super.key,
    required this.summary,
    required this.selected,
    required this.onTap,
  });

  final TagSummary summary;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BouncyPress(
      onTap: onTap,
      child: Card.filled(
        color: selected
            ? theme.colorScheme.primaryContainer
            : theme.colorScheme.surfaceContainer,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: LeafColors.sage.withValues(alpha: 0.35),
            child: const PhosphorIcon(PhosphorIconsRegular.list, size: 18),
          ),
          title: Text(summary.tag, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text(
            summary.plantCount == 1
                ? '1 plant'
                : '${summary.plantCount} plants',
          ),
          trailing: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: selected
                ? const PhosphorIcon(PhosphorIconsFill.checkCircle,
                    key: ValueKey('on'))
                : const PhosphorIcon(PhosphorIconsRegular.caretRight,
                    key: ValueKey('off')),
          ),
        ),
      ),
    );
  }
}

/// Animated bar of bulk actions shown while plants are selected.
class BulkActionBar extends StatelessWidget {
  const BulkActionBar({
    super.key,
    required this.selectedCount,
    required this.onAction,
    required this.onClear,
  });

  final int selectedCount;
  final ValueChanged<BulkAction> onAction;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      child: selectedCount == 0
          ? const SizedBox.shrink()
          : Card.filled(
              color: theme.colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '$selectedCount selected',
                            style: theme.textTheme.titleSmall,
                          ),
                        ),
                        TextButton(onPressed: onClear, child: const Text('Clear')),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final action in BulkAction.values)
                          FilledButton.tonal(
                            onPressed: () => onAction(action),
                            child: Text(action.label),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
