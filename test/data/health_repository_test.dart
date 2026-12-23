import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/health_repository.dart';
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

  test('starts empty with no snapshots and null latest', () async {
    final plantId = await createTestPlant('Monstera');
    expect(await repo.watchHealthSnapshots().first, isEmpty);
    expect(await repo.watchHealthSnapshots(plantId: plantId).first, isEmpty);
    expect(await repo.latestHealthSnapshot(plantId), isNull);
  });

  test('addHealthSnapshot clamps score, trims blank notes, and uses clock', () async {
    final plantId = await createTestPlant('Pothos');

    final highId = await repo.addHealthSnapshot(
      plantId: plantId,
      scorePercent: 145,
      note: '   ',
    );
    final lowId = await repo.addHealthSnapshot(
      plantId: plantId,
      recordedAt: DateTime(2026, 12, 20),
      scorePercent: -12,
      note: '  Yellow lower leaf  ',
    );

    final all = await repo.watchHealthSnapshots(plantId: plantId).first;
    expect(all.length, 2);

    final newest = all.first;
    expect(newest.id, highId);
    expect(newest.scorePercent, 100);
    expect(newest.note, isNull);
    expect(newest.recordedAt, currentTime);

    final older = all.last;
    expect(older.id, lowId);
    expect(older.scorePercent, 0);
    expect(older.note, 'Yellow lower leaf');
  });

  test('watchHealthSnapshots filters by plantId and orders newest first', () async {
    final plantA = await createTestPlant('Fern');
    final plantB = await createTestPlant('Snake Plant');

    await repo.addHealthSnapshot(
      plantId: plantA,
      recordedAt: DateTime(2026, 12, 10),
      scorePercent: 65,
    );
    await repo.addHealthSnapshot(
      plantId: plantA,
      recordedAt: DateTime(2026, 12, 20),
      scorePercent: 82,
    );
    await repo.addHealthSnapshot(
      plantId: plantB,
      recordedAt: DateTime(2026, 12, 22),
      scorePercent: 90,
    );

    final all = await repo.watchHealthSnapshots().first;
    expect(all.map((s) => s.scorePercent).toList(), [90, 82, 65]);

    final onlyA = await repo.watchHealthSnapshots(plantId: plantA).first;
    expect(onlyA.length, 2);
    expect(onlyA.map((s) => s.scorePercent).toList(), [82, 65]);

    final latestA = await repo.latestHealthSnapshot(plantA);
    expect(latestA?.scorePercent, 82);

    final latestB = await repo.latestHealthSnapshot(plantB);
    expect(latestB?.scorePercent, 90);
  });

  test('deleteHealthSnapshot removes targeted row and emits update', () async {
    final plantId = await createTestPlant('Calathea');
    final firstId = await repo.addHealthSnapshot(
      plantId: plantId,
      recordedAt: DateTime(2026, 12, 12),
      scorePercent: 60,
    );
    await repo.addHealthSnapshot(
      plantId: plantId,
      recordedAt: DateTime(2026, 12, 22),
      scorePercent: 78,
    );

    await repo.deleteHealthSnapshot(firstId);
    final remaining = await repo.watchHealthSnapshots(plantId: plantId).first;
    expect(remaining.length, 1);
    expect(remaining.first.scorePercent, 78);
  });

  test('deleting a plant cascades to its health snapshots only', () async {
    final plantA = await createTestPlant('Orchid');
    final plantB = await createTestPlant('Peace Lily');

    await repo.addHealthSnapshot(
      plantId: plantA,
      recordedAt: DateTime(2026, 12, 18),
      scorePercent: 72,
    );
    await repo.addHealthSnapshot(
      plantId: plantB,
      recordedAt: DateTime(2026, 12, 19),
      scorePercent: 88,
    );

    await repo.deletePlant(plantA);

    expect(await repo.watchHealthSnapshots(plantId: plantA).first, isEmpty);
    final all = await repo.watchHealthSnapshots().first;
    expect(all.length, 1);
    expect(all.first.plantId, plantB);
    expect(all.first.scorePercent, 88);
  });
}
