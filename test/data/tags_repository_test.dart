import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/tags_repository.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  final now = DateTime(2026, 12, 24, 9);

  Future<int> plant(String name) => repo.createPlant(PlantDraft(
        name: name,
        lightLevel: LightLevel.medium,
        waterIntervalDays: 7,
      ));

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => now);
  });
  tearDown(() => db.close());

  test('starts empty', () async {
    expect(await repo.watchPlantTags().first, isEmpty);
  });

  test('addPlantTag normalizes and ignores duplicates/invalid', () async {
    final id = await plant('Fern');
    expect(await repo.addPlantTag(id, ' #Balcony '), isTrue);
    expect(await repo.addPlantTag(id, 'balcony'), isFalse);
    expect(await repo.addPlantTag(id, '  '), isFalse);
    expect(await repo.tagsForPlant(id), ['balcony']);
  });

  test('bulkAddTag counts only newly tagged plants', () async {
    final a = await plant('A');
    final b = await plant('B');
    await repo.addPlantTag(a, 'shade');
    expect(await repo.bulkAddTag([a, b], 'Shade'), 1);
    expect(await repo.tagsForPlant(b), ['shade']);
  });

  test('bulkSetArchived archives and unarchives', () async {
    final a = await plant('A');
    final b = await plant('B');
    expect(await repo.bulkSetArchived([a, b], archived: true), 2);
    expect((await repo.getPlantById(a))!.isArchived, isTrue);
    expect(await repo.bulkSetArchived([a], archived: false), 1);
    expect((await repo.getPlantById(a))!.isArchived, isFalse);
    expect(await repo.bulkSetArchived(const [], archived: true), 0);
  });

  test('bulkWater logs a watering per plant', () async {
    final a = await plant('A');
    final b = await plant('B');
    expect(await repo.bulkWater([a, b, a]), 2);
    final logs = await repo.watchLogs().first;
    expect(logs.where((l) => l.actionType == CareActionType.water).length, 2);
  });

  test('deleting a plant cascades to its tags', () async {
    final a = await plant('A');
    await repo.addPlantTag(a, 'balcony');
    await repo.deletePlant(a);
    expect(await repo.watchPlantTags().first, isEmpty);
  });
}
