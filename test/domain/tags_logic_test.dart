import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/tags_logic.dart';
import 'package:leaflog/domain/models/tags_records.dart';

PlantTagRecord _tag(int id, int plantId, String tag) => PlantTagRecord(
      id: id,
      plantId: plantId,
      tag: tag,
      createdAt: DateTime(2026, 12, 1),
    );

void main() {
  final tags = [
    _tag(1, 1, 'balcony'),
    _tag(2, 2, 'balcony'),
    _tag(3, 1, 'pet safe'),
    _tag(4, 3, 'shade'),
    _tag(5, 2, 'pet safe'),
  ];

  test('normalizeTag trims, strips hashes, lowercases, collapses spaces', () {
    expect(TagsLogic.normalizeTag('  ##Pet   Safe '), 'pet safe');
    expect(TagsLogic.normalizeTag('BALCONY'), 'balcony');
    expect(TagsLogic.normalizeTag('   '), '');
  });

  test('validateTag rejects empty, long, and comma tags', () {
    expect(TagsLogic.validateTag(''), isNotNull);
    expect(TagsLogic.validateTag('a' * 33), isNotNull);
    expect(TagsLogic.validateTag('a,b'), isNotNull);
    expect(TagsLogic.validateTag('balcony'), isNull);
  });

  test('distinctTags and tagSummaries sort by count then name', () {
    expect(TagsLogic.distinctTags(tags), ['balcony', 'pet safe', 'shade']);
    final summaries = TagsLogic.tagSummaries(tags);
    expect(summaries.first.tag, 'balcony');
    expect(summaries.first.plantCount, 2);
    expect(summaries.last.tag, 'shade');
  });

  test('plantIdsForTag normalizes its argument', () {
    expect(TagsLogic.plantIdsForTag(tags, '#Balcony'), {1, 2});
    expect(TagsLogic.plantIdsForTag(tags, 'missing'), isEmpty);
  });

  test('tagsForPlant returns sorted tags for one plant', () {
    expect(TagsLogic.tagsForPlant(tags, 1), ['balcony', 'pet safe']);
    expect(TagsLogic.tagsForPlant(tags, 99), isEmpty);
  });

  test('commonTags intersects across the selection', () {
    expect(TagsLogic.commonTags(tags, [1, 2]), ['balcony', 'pet safe']);
    expect(TagsLogic.commonTags(tags, [1, 3]), isEmpty);
    expect(TagsLogic.commonTags(tags, const []), isEmpty);
  });

  test('suggestTags filters by query, exclusion, and limit', () {
    expect(TagsLogic.suggestTags(tags, 'pet'), ['pet safe']);
    expect(TagsLogic.suggestTags(tags, '', exclude: {'balcony'}),
        ['pet safe', 'shade']);
    expect(TagsLogic.suggestTags(tags, '', limit: 1), ['balcony']);
  });

  test('validateSelection requires at least one plant', () {
    expect(TagsLogic.validateSelection(const []), isNotNull);
    expect(TagsLogic.validateSelection([1, 1]), isNull);
  });

  test('BulkAction labels are user facing', () {
    expect(BulkAction.water.label, 'Water now');
    expect(BulkAction.archive.pastTense, 'Archived');
  });
}
