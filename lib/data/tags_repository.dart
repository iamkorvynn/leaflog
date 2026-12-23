import 'package:drift/drift.dart';

import '../domain/logic/tags_logic.dart';
import '../domain/models/care_action.dart';
import '../domain/models/tags_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for plant tags and bulk plant actions.
extension TagsRepositoryExtension on LeafLogRepository {
  Stream<List<PlantTagRecord>> watchPlantTags() {
    return (db.select(db.plantTags)
          ..orderBy([(t) => OrderingTerm.asc(t.tag)]))
        .watch()
        .map((rows) => rows.map(_mapTag).toList());
  }

  /// Adds [rawTag] to a plant. Returns true when a row was inserted;
  /// duplicates and invalid tags are ignored gracefully.
  Future<bool> addPlantTag(int plantId, String rawTag) async {
    if (TagsLogic.validateTag(rawTag) != null) return false;
    final tag = TagsLogic.normalizeTag(rawTag);
    final existing = await (db.select(db.plantTags)
          ..where((t) => t.plantId.equals(plantId) & t.tag.equals(tag)))
        .getSingleOrNull();
    if (existing != null) return false;
    await db.into(db.plantTags).insert(
          PlantTagsCompanion.insert(
            plantId: plantId,
            tag: tag,
            createdAt: repositoryNow(),
          ),
        );
    return true;
  }

  Future<void> removePlantTag(int tagId) {
    return (db.delete(db.plantTags)..where((t) => t.id.equals(tagId))).go();
  }

  Future<List<String>> tagsForPlant(int plantId) async {
    final rows = await (db.select(db.plantTags)
          ..where((t) => t.plantId.equals(plantId)))
        .get();
    return rows.map((r) => r.tag).toList()..sort();
  }

  /// Archives or unarchives every plant in [plantIds]; returns the count.
  Future<int> bulkSetArchived(Iterable<int> plantIds,
      {required bool archived}) async {
    final ids = plantIds.toSet();
    if (ids.isEmpty) return 0;
    return db.transaction(() async {
      var count = 0;
      for (final id in ids) {
        count += await (db.update(db.plants)..where((t) => t.id.equals(id)))
            .write(PlantsCompanion(
          isArchived: Value(archived),
          updatedAt: Value(repositoryNow()),
        ));
      }
      return count;
    });
  }

  /// Logs a watering for every plant; returns how many were watered.
  Future<int> bulkWater(Iterable<int> plantIds) async {
    var count = 0;
    for (final id in plantIds.toSet()) {
      await logCareAction(plantId: id, action: CareActionType.water);
      count++;
    }
    return count;
  }

  /// Adds [rawTag] to every plant; returns how many gained the tag.
  Future<int> bulkAddTag(Iterable<int> plantIds, String rawTag) async {
    var count = 0;
    for (final id in plantIds.toSet()) {
      if (await addPlantTag(id, rawTag)) count++;
    }
    return count;
  }
}

PlantTagRecord _mapTag(PlantTag row) => PlantTagRecord(
      id: row.id,
      plantId: row.plantId,
      tag: row.tag,
      createdAt: row.createdAt,
    );
