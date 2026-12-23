import 'package:material_ui/material_ui.dart';

import '../data/tags_repository.dart';
import '../domain/logic/tags_logic.dart';
import '../state/leaflog_controller.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/tags_widgets.dart';

/// Bottom sheet to add one tag to every plant in [plantIds].
/// Returns how many plants gained the tag, or null if cancelled.
Future<int?> showAddTagSheet(
  BuildContext context, {
  required Set<int> plantIds,
}) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _AddTagSheet(plantIds: plantIds),
  );
}

class _AddTagSheet extends StatefulWidget {
  const _AddTagSheet({required this.plantIds});

  final Set<int> plantIds;

  @override
  State<_AddTagSheet> createState() => _AddTagSheetState();
}

class _AddTagSheetState extends State<_AddTagSheet> {
  final _controller = TextEditingController();
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final error = TagsLogic.validateTag(_controller.text);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() => _saving = true);
    final repo = LeafLogScope.of(context).repository;
    final count = await repo.bulkAddTag(widget.plantIds, _controller.text);
    if (!mounted) return;
    Navigator.of(context).pop(count);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = LeafLogScope.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 8,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Add tag', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(
            widget.plantIds.length == 1
                ? 'Tag 1 selected plant.'
                : 'Tag ${widget.plantIds.length} selected plants.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
            onChanged: (_) => setState(() => _error = null),
            decoration: InputDecoration(
              labelText: 'Tag name',
              hintText: 'e.g. balcony, pet safe, wishlist corner',
              errorText: _error,
              prefixIcon:
                  const PhosphorIcon(PhosphorIconsRegular.leaf, size: 18),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          StreamBuilder(
            stream: controller.repository.watchPlantTags(),
            builder: (context, snapshot) {
              final suggestions = TagsLogic.suggestTags(
                snapshot.data ?? const [],
                _controller.text,
              );
              if (suggestions.isEmpty) return const SizedBox.shrink();
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final tag in suggestions)
                    TagChip(
                      tag: tag,
                      onTap: () => setState(() {
                        _controller.text = tag;
                        _error = null;
                      }),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed:
                      _saving ? null : () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: _saving ? null : _save,
                  child: Text(_saving ? 'Saving…' : 'Add tag'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
