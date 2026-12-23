import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/deepstats_repository.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => DateTime(2026, 12, 24, 9));
  });
  tearDown(() => db.close());

  test('empty database yields empty stats', () async {
    final stats = await repo.deepStatsSummary();
    expect(stats.rooms, isEmpty);
    expect(stats.consistencyScore, 0);
    expect(stats.adherence.length, 8);
  });

  test('summary reflects plants, rooms, and logged care', () async {
    final fern = await repo.createPlant(const PlantDraft(
      name: 'Fern',
      room: 'Bath',
      species: 'Nephrolepis',
      lightLevel: LightLevel.medium,
      waterIntervalDays: 4,
    ));
    await repo.createPlant(const PlantDraft(
      name: 'Palm',
      room: 'Kitchen',
      lightLevel: LightLevel.brightIndirect,
      waterIntervalDays: 7,
    ));
    await repo.logCareAction(plantId: fern, action: CareActionType.water);
    final stats = await repo.deepStatsSummary();
    expect(stats.rooms.length, 2);
    expect(stats.mostCaredPlantName, 'Fern');
    expect(stats.actionMix[CareActionType.water], 1.0);
    expect(stats.consistencyScore, greaterThan(0));
  });

  test('watchDeepStats emits a summary', () async {
    final stats = await repo.watchDeepStats().first;
    expect(stats.adherence.length, 8);
  });
}
