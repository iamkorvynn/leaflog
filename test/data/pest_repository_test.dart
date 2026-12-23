import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/pest_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/pest_records.dart';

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

  test('starts empty with no pest incidents or treatments', () async {
    final plantId = await createTestPlant('Monstera');
    expect(await repo.watchPestIncidents().first, isEmpty);
    expect(await repo.watchPestIncidents(plantId: plantId).first, isEmpty);
    expect(await repo.watchAllTreatments().first, isEmpty);
  });

  test('addPestIncident trims fields, normalizes blank notes, and uses clock', () async {
    final plantId = await createTestPlant('Fiddle Leaf Fig');

    final openId = await repo.addPestIncident(
      plantId: plantId,
      pestName: '  Fungus gnats  ',
      severity: PestSeverity.moderate,
      note: '   ',
    );
    final resolvedId = await repo.addPestIncident(
      plantId: plantId,
      detectedAt: DateTime(2026, 12, 10),
      pestName: 'Scale',
      severity: PestSeverity.high,
      status: PestStatus.resolved,
      note: '  Cleared stems  ',
    );

    final incidents = await repo.watchPestIncidents(plantId: plantId).first;
    expect(incidents.length, 2);

    final first = incidents.firstWhere((i) => i.id == openId);
    expect(first.pestName, 'Fungus gnats');
    expect(first.note, isNull);
    expect(first.detectedAt, currentTime);
    expect(first.resolvedAt, isNull);

    final second = incidents.firstWhere((i) => i.id == resolvedId);
    expect(second.status, PestStatus.resolved);
    expect(second.note, 'Cleared stems');
    expect(second.resolvedAt, currentTime);
  });

  test('watchPestIncidents filters by plantId', () async {
    final plantA = await createTestPlant('Calathea');
    final plantB = await createTestPlant('Pothos');

    await repo.addPestIncident(
      plantId: plantA,
      detectedAt: DateTime(2026, 12, 20),
      pestName: 'Spider mites',
      severity: PestSeverity.high,
    );
    await repo.addPestIncident(
      plantId: plantB,
      detectedAt: DateTime(2026, 12, 22),
      pestName: 'Mealybugs',
      severity: PestSeverity.moderate,
    );

    expect((await repo.watchPestIncidents().first).length, 2);
    final onlyA = await repo.watchPestIncidents(plantId: plantA).first;
    expect(onlyA.length, 1);
    expect(onlyA.first.pestName, 'Spider mites');
  });

  test('updatePestIncidentStatus sets and clears resolvedAt properly', () async {
    final plantId = await createTestPlant('Alocasia');
    final id = await repo.addPestIncident(
      plantId: plantId,
      detectedAt: DateTime(2026, 12, 15),
      pestName: 'Thrips',
      severity: PestSeverity.critical,
    );

    await repo.updatePestIncidentStatus(id, PestStatus.treating);
    var row = (await repo.watchPestIncidents(plantId: plantId).first).single;
    expect(row.status, PestStatus.treating);
    expect(row.resolvedAt, isNull);

    final resolvedTime = DateTime(2026, 12, 23, 18, 0);
    await repo.updatePestIncidentStatus(
      id,
      PestStatus.resolved,
      resolvedAt: resolvedTime,
    );
    row = (await repo.watchPestIncidents(plantId: plantId).first).single;
    expect(row.status, PestStatus.resolved);
    expect(row.resolvedAt, resolvedTime);

    await repo.updatePestIncidentStatus(id, PestStatus.monitoring);
    row = (await repo.watchPestIncidents(plantId: plantId).first).single;
    expect(row.status, PestStatus.monitoring);
    expect(row.resolvedAt, isNull);
  });

  test('treatment CRUD adds, orders newest first, and deletes targeted row', () async {
    final plantId = await createTestPlant('Rubber Plant');
    final incidentId = await repo.addPestIncident(
      plantId: plantId,
      detectedAt: DateTime(2026, 12, 14),
      pestName: 'Aphids',
      severity: PestSeverity.moderate,
    );

    final olderId = await repo.addTreatment(
      incidentId: incidentId,
      treatedAt: DateTime(2026, 12, 15),
      treatment: '  Insecticidal soap  ',
      note: '   ',
    );
    final newerId = await repo.addTreatment(
      incidentId: incidentId,
      treatedAt: DateTime(2026, 12, 21),
      treatment: 'Neem oil rinse',
      note: '  Undersides of leaves  ',
    );

    final list = await repo.watchTreatments(incidentId).first;
    expect(list.map((t) => t.id).toList(), [newerId, olderId]);
    expect(list.first.treatment, 'Neem oil rinse');
    expect(list.first.note, 'Undersides of leaves');
    expect(list.last.treatment, 'Insecticidal soap');
    expect(list.last.note, isNull);

    await repo.deleteTreatment(olderId);
    final remaining = await repo.watchTreatments(incidentId).first;
    expect(remaining.length, 1);
    expect(remaining.single.id, newerId);
  });

  test('deleting an incident cascades to its treatments and restore recovers both', () async {
    final plantId = await createTestPlant('Fern');
    final incidentId = await repo.addPestIncident(
      plantId: plantId,
      detectedAt: DateTime(2026, 12, 12),
      pestName: 'Powdery mildew',
      severity: PestSeverity.high,
      status: PestStatus.treating,
    );
    await repo.addTreatment(
      incidentId: incidentId,
      treatedAt: DateTime(2026, 12, 13),
      treatment: 'Bicarbonate spray',
    );

    final savedIncident =
        (await repo.watchPestIncidents(plantId: plantId).first).single;
    final savedTreatments = await repo.watchTreatments(incidentId).first;

    await repo.deletePestIncident(incidentId);
    expect(await repo.watchPestIncidents(plantId: plantId).first, isEmpty);
    expect(await repo.watchTreatments(incidentId).first, isEmpty);

    await repo.restorePestIncident(
      incident: savedIncident,
      treatments: savedTreatments,
    );
    final restoredIncidents =
        await repo.watchPestIncidents(plantId: plantId).first;
    final restoredTreatments = await repo.watchTreatments(incidentId).first;
    expect(restoredIncidents.length, 1);
    expect(restoredIncidents.single.pestName, 'Powdery mildew');
    expect(restoredTreatments.length, 1);
    expect(restoredTreatments.single.treatment, 'Bicarbonate spray');
  });

  test('deleting a plant cascades to its incidents and treatments only', () async {
    final plantA = await createTestPlant('Orchid');
    final plantB = await createTestPlant('Peace Lily');

    final incA = await repo.addPestIncident(
      plantId: plantA,
      detectedAt: DateTime(2026, 12, 18),
      pestName: 'Mealybugs',
      severity: PestSeverity.high,
    );
    await repo.addTreatment(
      incidentId: incA,
      treatedAt: DateTime(2026, 12, 19),
      treatment: 'Alcohol swab',
    );

    final incB = await repo.addPestIncident(
      plantId: plantB,
      detectedAt: DateTime(2026, 12, 20),
      pestName: 'Root rot',
      severity: PestSeverity.critical,
    );
    await repo.addTreatment(
      incidentId: incB,
      treatedAt: DateTime(2026, 12, 21),
      treatment: 'Trimmed roots',
    );

    await repo.deletePlant(plantA);

    expect(await repo.watchPestIncidents(plantId: plantA).first, isEmpty);
    expect(await repo.watchTreatments(incA).first, isEmpty);

    final remainingIncidents = await repo.watchPestIncidents().first;
    expect(remainingIncidents.length, 1);
    expect(remainingIncidents.single.plantId, plantB);
    expect(
      (await repo.watchTreatments(incB).first).single.treatment,
      'Trimmed roots',
    );
  });
}
