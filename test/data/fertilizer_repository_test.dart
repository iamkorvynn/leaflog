import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/fertilizer_repository.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';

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

  Future<int> createTestPlant(String name) {
    return repo.createPlant(
      PlantDraft(
        name: name,
        lightLevel: LightLevel.brightIndirect,
        waterIntervalDays: 7,
      ),
    );
  }

  test('starts empty with no logs and null lastFertilizerLog', () async {
    final plantId = await createTestPlant('Monstera');
    expect(await repo.watchFertilizerLogs().first, isEmpty);
    expect(await repo.watchFertilizerLogs(plantId: plantId).first, isEmpty);
    expect(await repo.lastFertilizerLog(plantId), isNull);
  });

  test('addFertilizerLog trims fields, stores optional NPK, and defaults to clock', () async {
    final plantId = await createTestPlant('Pothos');

    final firstId = await repo.addFertilizerLog(
      plantId: plantId,
      productName: '  Balanced Grow  ',
      concentrationMlPerL: 2.5,
      volumeMl: 1000,
      nitrogenPct: 10,
      phosphorusPct: 5,
      potassiumPct: 5,
      note: '   ',
    );
    final secondId = await repo.addFertilizerLog(
      plantId: plantId,
      appliedAt: DateTime(2026, 12, 10),
      productName: 'Seaweed Tonic',
      concentrationMlPerL: 4.0,
      volumeMl: 500,
      note: '  Half rate after repotting  ',
    );

    final logs = await repo.watchFertilizerLogs(plantId: plantId).first;
    expect(logs.length, 2);

    final newest = logs.first;
    expect(newest.id, firstId);
    expect(newest.appliedAt, currentTime);
    expect(newest.productName, 'Balanced Grow');
    expect(newest.concentrationMlPerL, 2.5);
    expect(newest.volumeMl, 1000);
    expect(newest.nitrogenPct, 10);
    expect(newest.phosphorusPct, 5);
    expect(newest.potassiumPct, 5);
    expect(newest.note, isNull);

    final older = logs.last;
    expect(older.id, secondId);
    expect(older.nitrogenPct, isNull);
    expect(older.phosphorusPct, isNull);
    expect(older.potassiumPct, isNull);
    expect(older.note, 'Half rate after repotting');
  });

  test('watchFertilizerLogs filters by plantId and orders newest first', () async {
    final plantA = await createTestPlant('Fern');
    final plantB = await createTestPlant('Ficus');

    await repo.addFertilizerLog(
      plantId: plantA,
      appliedAt: DateTime(2026, 12, 1),
      productName: 'Feed A1',
      concentrationMlPerL: 2,
      volumeMl: 500,
    );
    await repo.addFertilizerLog(
      plantId: plantA,
      appliedAt: DateTime(2026, 12, 15),
      productName: 'Feed A2',
      concentrationMlPerL: 3,
      volumeMl: 750,
    );
    await repo.addFertilizerLog(
      plantId: plantB,
      appliedAt: DateTime(2026, 12, 20),
      productName: 'Feed B1',
      concentrationMlPerL: 5,
      volumeMl: 1000,
    );

    final all = await repo.watchFertilizerLogs().first;
    expect(all.map((l) => l.productName).toList(), [
      'Feed B1',
      'Feed A2',
      'Feed A1',
    ]);

    final onlyA = await repo.watchFertilizerLogs(plantId: plantA).first;
    expect(onlyA.map((l) => l.productName).toList(), ['Feed A2', 'Feed A1']);

    final lastA = await repo.lastFertilizerLog(plantA);
    expect(lastA?.productName, 'Feed A2');

    final lastB = await repo.lastFertilizerLog(plantB);
    expect(lastB?.productName, 'Feed B1');
  });

  test('deleteFertilizerLog removes only the targeted entry', () async {
    final plantId = await createTestPlant('Calathea');
    final id1 = await repo.addFertilizerLog(
      plantId: plantId,
      appliedAt: DateTime(2026, 12, 5),
      productName: 'First Feed',
      concentrationMlPerL: 2,
      volumeMl: 500,
    );
    await repo.addFertilizerLog(
      plantId: plantId,
      appliedAt: DateTime(2026, 12, 19),
      productName: 'Second Feed',
      concentrationMlPerL: 3,
      volumeMl: 800,
    );

    await repo.deleteFertilizerLog(id1);
    final remaining = await repo.watchFertilizerLogs(plantId: plantId).first;
    expect(remaining.length, 1);
    expect(remaining.first.productName, 'Second Feed');
  });

  test('deleting a plant cascades to its fertilizer logs only', () async {
    final plantA = await createTestPlant('Alocasia');
    final plantB = await createTestPlant('Jade');

    await repo.addFertilizerLog(
      plantId: plantA,
      appliedAt: DateTime(2026, 12, 10),
      productName: 'Aroid Mix',
      concentrationMlPerL: 4,
      volumeMl: 1000,
    );
    await repo.addFertilizerLog(
      plantId: plantB,
      appliedAt: DateTime(2026, 12, 12),
      productName: 'Succulent Feed',
      concentrationMlPerL: 1.5,
      volumeMl: 400,
    );

    await repo.deletePlant(plantA);

    expect(await repo.watchFertilizerLogs(plantId: plantA).first, isEmpty);
    final all = await repo.watchFertilizerLogs().first;
    expect(all.length, 1);
    expect(all.first.plantId, plantB);
    expect(all.first.productName, 'Succulent Feed');
  });
}
