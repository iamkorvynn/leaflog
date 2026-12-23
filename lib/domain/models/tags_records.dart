/// A tag attached to one plant. Tags form lightweight collections.
class PlantTagRecord {
  const PlantTagRecord({
    required this.id,
    required this.plantId,
    required this.tag,
    required this.createdAt,
  });

  final int id;
  final int plantId;
  final String tag;
  final DateTime createdAt;
}

/// Aggregate count for one distinct tag.
class TagSummary {
  const TagSummary({required this.tag, required this.plantCount});

  final String tag;
  final int plantCount;
}

/// Bulk operations that can be applied to a plant selection.
enum BulkAction {
  archive,
  unarchive,
  water,
  addTag;

  String get label => switch (this) {
        BulkAction.archive => 'Archive',
        BulkAction.unarchive => 'Unarchive',
        BulkAction.water => 'Water now',
        BulkAction.addTag => 'Add tag',
      };

  String get pastTense => switch (this) {
        BulkAction.archive => 'Archived',
        BulkAction.unarchive => 'Unarchived',
        BulkAction.water => 'Watered',
        BulkAction.addTag => 'Tagged',
      };
}
