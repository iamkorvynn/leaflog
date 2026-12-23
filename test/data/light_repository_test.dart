import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/light_repository.dart';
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

  Future<int> createTestPlant(
    String name, {
    LightLevel lightLevel = LightLevel.brightIndirect,
  }) {
    return repo.createPlant(
      PlantDraft(
        name: name,
        lightLevel: lightLevel,
        waterIntervalDays: 7,
      ),
    );
  }

  test('starts empty with no light logs', () async {
    final plantId = await createTestPlant('Calathea');
    expect(await repo.watchLightLogs().first, isEmpty);
    expect(await repo.watchLightLogs(plantId: plantId).first, isEmpty);
  });

  test('addLightLog trims optional fields and defaults timestamp to clock', () async {
    final plantId = await createTestPlant('Fiddle Leaf Fig');

    final firstId = await repo.addLightLog(
      plantId: plantId,
      hoursOfLight: 7.5,
      intensityLux: 6200,
      location: '  South window  ',
      note: '   ',
    );
    final secondId = await repo.addLightLog(
      plantId: plantId,
      recordedAt: DateTime(2026, 12, 20),
      hoursOfLight: 4.0,
      note: '  Cloudy afternoon  ',
    );

    final logs = await repo.watchLightLogs(plantId: plantId).first;
    expect(logs.length, 2);

    final newest = logs.first;
    expect(newest.id, firstId);
    expect(newest.recordedAt, currentTime);
    expect(newest.hoursOfLight, 7.5);
    expect(newest.intensityLux, 6200);
    expect(newest.location, 'South window');
    expect(newest.note, isNull);

    final older = logs.last;
    expect(older.id, secondId);
    expect(older.hoursOfLight, 4.0);
    expect(older.intensityLux, isNull);
    expect(older.location, isNull);
    expect(older.note, 'Cloudy afternoon');
  });

  test('watchLightLogs filters by plantId and orders newest first', () async {
    final plantA = await createTestPlant('Pothos', lightLevel: LightLevel.medium);
    final plantB = await createTestPlant('Jade', lightLevel: LightLevel.direct);

    await repo.addLightLog(
      plantId: plantA,
      recordedAt: DateTime(2026, 12, 10),
      hoursOfLight: 4.5,
    );
    await repo.addLightLog(
      plantId: plantA,
      recordedAt: DateTime(2026, 12, 22),
      hoursOfLight: 5.5,
    );
    await repo.addLightLog(
      plantId: plantB,
      recordedAt: DateTime(2026, 12, 23),
      hoursOfLight: 8.5,
    );

    final all = await repo.watchLightLogs().first;
    expect(all.map((l) => l.hoursOfLight).toList(), [8.5, 5.5, 4.5]);

    final onlyA = await repo.watchLightLogs(plantId: plantA).first;
    expect(onlyA.map((l) => l.hoursOfLight).toList(), [5.5, 4.5]);
  });

  test('deleteLightLog removes only the targeted entry', () async {
    final plantId = await createTestPlant('Fern');
    final id1 = await repo.addLightLog(
      plantId: plantId,
      recordedAt: DateTime(2026, 12, 12),
      hoursOfLight: 3.0,
    );
    await repo.addLightLog(
      plantId: plantId,
      recordedAt: DateTime(2026, 12, 18),
      hoursOfLight: 3.5,
    );

    await repo.deleteLightLog(id1);
    final remaining = await repo.watchLightLogs(plantId: plantId).first;
    expect(remaining.length, 1);
    expect(remaining.first.hoursOfLight, 3.5);
  });

  test('deleting a plant cascades to its light logs only', () async {
    final plantA = await createTestPlant('Monstera');
    final plantB = await createTestPlant('ZZ Plant', lightLevel: LightLevel.low);

    await repo.addLightLog(
      plantId: plantA,
      recordedAt: DateTime(2026, 12, 15),
      hoursOfLight: 6.5,
    );
    await repo.addLightLog(
      plantId: plantB,
      recordedAt: DateTime(2026, 12, 16),
      hoursOfLight: 2.5,
    );

    await repo.deletePlant(plantA);

    expect(await repo.watchLightLogs(plantId: plantA).first, isEmpty);
    final all = await repo.watchLightLogs().first;
    expect(all.length, 1);
    expect(all.first.plantId, plantB);
    expect(all.first.hoursOfLight, 2.5);
  });
}
