import '../models/tags_records.dart';

/// Pure tag normalization, grouping, and suggestion logic.
abstract final class TagsLogic {
  static const int maxTagLength = 32;

  /// Normalizes user input: trims, strips leading '#', lowercases, and
  /// collapses runs of whitespace to single spaces.
  static String normalizeTag(String raw) {
    var value = raw.trim();
    while (value.startsWith('#')) {
      value = value.substring(1).trim();
    }
    return value.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Returns an error message, or null when [raw] is a usable tag.
  static String? validateTag(String raw) {
    final tag = normalizeTag(raw);
    if (tag.isEmpty) return 'Enter a tag.';
    if (tag.length > maxTagLength) {
      return 'Tags can be at most $maxTagLength characters.';
    }
    if (tag.contains(',')) return 'Tags cannot contain commas.';
    return null;
  }

  static List<String> distinctTags(List<PlantTagRecord> tags) {
    final set = tags.map((t) => t.tag).toSet().toList()..sort();
    return set;
  }

  static List<TagSummary> tagSummaries(List<PlantTagRecord> tags) {
    final counts = <String, int>{};
    for (final t in tags) {
      counts[t.tag] = (counts[t.tag] ?? 0) + 1;
    }
    final list = counts.entries
        .map((e) => TagSummary(tag: e.key, plantCount: e.value))
        .toList()
      ..sort((a, b) {
        final byCount = b.plantCount.compareTo(a.plantCount);
        return byCount != 0 ? byCount : a.tag.compareTo(b.tag);
      });
    return list;
  }

  static Set<int> plantIdsForTag(List<PlantTagRecord> tags, String tag) {
    final normalized = normalizeTag(tag);
    return tags.where((t) => t.tag == normalized).map((t) => t.plantId).toSet();
  }

  static List<String> tagsForPlant(List<PlantTagRecord> tags, int plantId) {
    final list =
        tags.where((t) => t.plantId == plantId).map((t) => t.tag).toList()
          ..sort();
    return list;
  }

  /// Tags present on every plant in [plantIds] (empty when no plants).
  static List<String> commonTags(
    List<PlantTagRecord> tags,
    Iterable<int> plantIds,
  ) {
    final ids = plantIds.toSet();
    if (ids.isEmpty) return const [];
    Set<String>? common;
    for (final id in ids) {
      final mine = tagsForPlant(tags, id).toSet();
      common = common == null ? mine : common.intersection(mine);
      if (common.isEmpty) return const [];
    }
    return common!.toList()..sort();
  }

  /// Existing tags matching [query] that are not already in [exclude].
  static List<String> suggestTags(
    List<PlantTagRecord> tags,
    String query, {
    Set<String> exclude = const {},
    int limit = 6,
  }) {
    final q = normalizeTag(query);
    return distinctTags(tags)
        .where((t) => !exclude.contains(t))
        .where((t) => q.isEmpty || t.contains(q))
        .take(limit < 0 ? 0 : limit)
        .toList();
  }

  /// Validates a bulk selection, returning an error or null.
  static String? validateSelection(Iterable<int> plantIds) {
    if (plantIds.toSet().isEmpty) return 'Select at least one plant.';
    return null;
  }
}
