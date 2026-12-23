import 'package:material_ui/material_ui.dart';

import '../data/tags_repository.dart';
import '../domain/logic/tags_logic.dart';
import '../domain/models/tags_records.dart';
import '../state/leaflog_controller.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/tags_widgets.dart';
import 'tags_form.dart';

/// Tag collections plus multi-select bulk actions over the plant list.
class TagsScreen extends StatefulWidget {
  const TagsScreen({super.key});

  @override
  State<TagsScreen> createState() => _TagsScreenState();
}

class _TagsScreenState extends State<TagsScreen> {
  String? _activeTag;
  final Set<int> _selected = {};

  Future<void> _runBulk(BulkAction action) async {
    final controller = LeafLogScope.of(context);
    final repo = controller.repository;
    final ids = Set<int>.of(_selected);
    if (ids.isEmpty) return;
    int count;
    switch (action) {
      case BulkAction.addTag:
        final added = await showAddTagSheet(context, plantIds: ids);
        if (added == null || !mounted) return;
        count = added;
      case BulkAction.archive:
      case BulkAction.unarchive:
      case BulkAction.water:
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text('${action.label} ${ids.length} plants?'),
            content: Text(action == BulkAction.water
                ? 'A watering will be logged for each selected plant and its schedule advanced.'
                : 'This applies to every selected plant. You can undo it by selecting them again.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(action.label),
              ),
            ],
          ),
        );
        if (confirmed != true || !mounted) return;
        count = switch (action) {
          BulkAction.archive =>
            await repo.bulkSetArchived(ids, archived: true),
          BulkAction.unarchive =>
            await repo.bulkSetArchived(ids, archived: false),
          BulkAction.water => await repo.bulkWater(ids),
          BulkAction.addTag => 0,
        };
    }
    if (!mounted) return;
    setState(_selected.clear);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${action.pastTense} $count plants.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Tags & bulk actions')),
      body: StreamBuilder<List<PlantTagRecord>>(
        stream: controller.repository.watchPlantTags(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return LeafEmptyState(
              illustration: LeafIllustrationKind.noResults,
              title: 'Could not load tags',
              message: 'Something went wrong reading your tags.',
              actionLabel: 'Retry',
              onAction: () => setState(() {}),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final tags = snapshot.data!;
          final summaries = TagsLogic.tagSummaries(tags);
          var plants = controller.plants;
          if (_activeTag != null) {
            final ids = TagsLogic.plantIdsForTag(tags, _activeTag!);
            plants = plants.where((p) => ids.contains(p.id)).toList();
          }
          if (controller.plants.isEmpty) {
            return const LeafEmptyState(
              illustration: LeafIllustrationKind.emptyGarden,
              title: 'No plants to tag yet',
              message:
                  'Add a plant first, then group plants with tags and act on them in bulk.',
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              FadeSlideEntrance(
                child: Text('Collections', style: theme.textTheme.titleLarge),
              ),
              const SizedBox(height: 8),
              if (summaries.isEmpty)
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 40),
                  child: Text(
                    'No tags yet. Select plants below and choose Add tag.',
                    style: theme.textTheme.bodyMedium,
                  ),
                )
              else
                for (var i = 0; i < summaries.length; i++)
                  FadeSlideEntrance(
                    delay: Duration(milliseconds: 40 * i),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: TagSummaryTile(
                        summary: summaries[i],
                        selected: _activeTag == summaries[i].tag,
                        onTap: () => setState(() {
                          _activeTag = _activeTag == summaries[i].tag
                              ? null
                              : summaries[i].tag;
                        }),
                      ),
                    ),
                  ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _activeTag == null
                          ? 'Select plants'
                          : 'Plants tagged $_activeTag',
                      style: theme.textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(
                      () => _selected.addAll(plants.map((p) => p.id)),
                    ),
                    child: const Text('Select all'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              BulkActionBar(
                selectedCount: _selected.length,
                onAction: _runBulk,
                onClear: () => setState(_selected.clear),
              ),
              if (_selected.isNotEmpty) const SizedBox(height: 8),
              if (plants.isEmpty)
                const LeafEmptyState(
                  illustration: LeafIllustrationKind.noResults,
                  title: 'No plants with this tag',
                  message: 'Tap the tag again to see every plant.',
                )
              else
                for (var i = 0; i < plants.length; i++)
                  FadeSlideEntrance(
                    delay: Duration(milliseconds: 30 * i),
                    child: Card.outlined(
                      child: CheckboxListTile(
                        value: _selected.contains(plants[i].id),
                        onChanged: (checked) => setState(() {
                          if (checked == true) {
                            _selected.add(plants[i].id);
                          } else {
                            _selected.remove(plants[i].id);
                          }
                        }),
                        secondary: const PhosphorIcon(
                            PhosphorIconsRegular.plant,
                            size: 22),
                        title: Text(plants[i].name,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text(
                          [
                            plants[i].displayRoom,
                            if (plants[i].isArchived) 'Archived',
                            ...TagsLogic.tagsForPlant(tags, plants[i].id),
                          ].join(' · '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
