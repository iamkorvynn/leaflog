import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/propagation_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/propagation_records.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  late DateTime currentTime;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    currentTime = DateTime(2026, 12, 24, 9, 0);
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => currentTime);
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> createParentPlant(String name) {
    return repo.createPlant(
      PlantDraft(
        name: name,
        lightLevel: LightLevel.brightIndirect,
        waterIntervalDays: 7,
      ),
    );
  }

  test('starts empty with no propagation records', () async {
    final plantId = await createParentPlant('Monstera');
    expect(await repo.watchPropagations().first, isEmpty);
    expect(await repo.watchPropagations(parentPlantId: plantId).first, isEmpty);
  });

  test('addPropagation supports standalone null parent and trims blank notes', () async {
    final standaloneId = await repo.addPropagation(
      method: PropagationMethod.water,
      note: '   ',
    );
    final linkedParent = await createParentPlant('Pothos');
    final linkedId = await repo.addPropagation(
      parentPlantId: linkedParent,
      method: PropagationMethod.stemCutting,
      startedAt: DateTime(2026, 12, 18),
      note: '  Two nodes submerged  ',
    );

    final all = await repo.watchPropagations().first;
    expect(all.length, 2);

    final standalone = all.firstWhere((r) => r.id == standaloneId);
    expect(standalone.parentPlantId, isNull);
    expect(standalone.method, PropagationMethod.water);
    expect(standalone.status, PropagationStatus.started);
    expect(standalone.startedAt, currentTime);
    expect(standalone.rootedAt, isNull);
    expect(standalone.pottedAt, isNull);
    expect(standalone.note, isNull);

    final linked = all.firstWhere((r) => r.id == linkedId);
    expect(linked.parentPlantId, linkedParent);
    expect(linked.note, 'Two nodes submerged');
  });

  test('watchPropagations filters by parentPlantId', () async {
    final plantA = await createParentPlant('Fiddle Leaf Fig');
    final plantB = await createParentPlant('Spider Plant');

    await repo.addPropagation(
      parentPlantId: plantA,
      method: PropagationMethod.airLayering,
      startedAt: DateTime(2026, 12, 1),
    );
    await repo.addPropagation(
      parentPlantId: plantB,
      method: PropagationMethod.division,
      startedAt: DateTime(2026, 12, 15),
    );
    await repo.addPropagation(
      method: PropagationMethod.leafCutting,
      startedAt: DateTime(2026, 12, 20),
    );

    expect((await repo.watchPropagations().first).length, 3);
    final onlyA = await repo.watchPropagations(parentPlantId: plantA).first;
    expect(onlyA.length, 1);
    expect(onlyA.first.method, PropagationMethod.airLayering);
  });

  test('updatePropagationStatus preserves rootedAt when advancing to potted', () async {
    final id = await repo.addPropagation(
      method: PropagationMethod.water,
      startedAt: DateTime(2026, 12, 1),
    );

    await repo.updatePropagationStatus(id, PropagationStatus.rooting);
    var row = (await repo.watchPropagations().first).single;
    expect(row.status, PropagationStatus.rooting);
    expect(row.rootedAt, isNull);
    expect(row.pottedAt, isNull);

    final rootedTime = DateTime(2026, 12, 14, 12, 0);
    await repo.updatePropagationStatus(
      id,
      PropagationStatus.rooted,
      rootedAt: rootedTime,
    );
    row = (await repo.watchPropagations().first).single;
    expect(row.status, PropagationStatus.rooted);
    expect(row.rootedAt, rootedTime);
    expect(row.pottedAt, isNull);

    final pottedTime = DateTime(2026, 12, 22, 15, 0);
    await repo.updatePropagationStatus(
      id,
      PropagationStatus.potted,
      pottedAt: pottedTime,
    );
    row = (await repo.watchPropagations().first).single;
    expect(row.status, PropagationStatus.potted);
    expect(row.rootedAt, rootedTime);
    expect(row.pottedAt, pottedTime);

    await repo.updatePropagationStatus(id, PropagationStatus.started);
    row = (await repo.watchPropagations().first).single;
    expect(row.status, PropagationStatus.started);
    expect(row.rootedAt, isNull);
    expect(row.pottedAt, isNull);
  });

  test('deletePropagation removes record and restorePropagation recovers it', () async {
    final plantId = await createParentPlant('ZZ Plant');
    final id = await repo.addPropagation(
      parentPlantId: plantId,
      method: PropagationMethod.leafCutting,
      startedAt: DateTime(2026, 11, 28),
      status: PropagationStatus.rooted,
      rootedAt: DateTime(2026, 12, 20),
      note: 'Firm rhizome forming',
    );

    final saved = (await repo.watchPropagations().first).single;
    await repo.deletePropagation(id);
    expect(await repo.watchPropagations().first, isEmpty);

    await repo.restorePropagation(saved);
    final restored = (await repo.watchPropagations().first).single;
    expect(restored.id, saved.id);
    expect(restored.parentPlantId, plantId);
    expect(restored.status, PropagationStatus.rooted);
    expect(restored.rootedAt, saved.rootedAt);
    expect(restored.note, 'Firm rhizome forming');
  });

  test('deleting parent plant sets parentPlantId to null instead of deleting propagation', () async {
    final parentId = await createParentPlant('Philodendron');
    final propId = await repo.addPropagation(
      parentPlantId: parentId,
      method: PropagationMethod.stemCutting,
      startedAt: DateTime(2026, 12, 5),
      status: PropagationStatus.rooting,
      note: 'Keep after parent removed',
    );

    await repo.deletePlant(parentId);

    final remaining = await repo.watchPropagations().first;
    expect(remaining.length, 1);
    expect(remaining.single.id, propId);
    expect(remaining.single.parentPlantId, isNull);
    expect(remaining.single.status, PropagationStatus.rooting);
    expect(remaining.single.note, 'Keep after parent removed');
  });
}
