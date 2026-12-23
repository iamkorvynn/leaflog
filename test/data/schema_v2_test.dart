import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/app_preferences.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/units.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  late DateTime currentTime;

  setUp(() {
    currentTime = DateTime(2026, 12, 26, 10, 0);
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => currentTime);
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> insertPlant({String name = 'Fern'}) {
    return repo.createPlant(
      PlantDraft(
        name: name,
        lightLevel: LightLevel.medium,
        waterIntervalDays: 5,
      ),
    );
  }

  group('Schema v2 baseline', () {
    test('reports schemaVersion 2', () {
      expect(db.schemaVersion, 2);
    });

    test('all new v2 tables start completely empty', () async {
      expect(await db.select(db.healthSnapshots).get(), isEmpty);
      expect(await db.select(db.weatherEntries).get(), isEmpty);
      expect(await db.select(db.fertilizerLogs).get(), isEmpty);
      expect(await db.select(db.lightLogs).get(), isEmpty);
      expect(await db.select(db.pestIncidents).get(), isEmpty);
      expect(await db.select(db.pestTreatments).get(), isEmpty);
      expect(await db.select(db.propagations).get(), isEmpty);
      expect(await db.select(db.plantTags).get(), isEmpty);
      expect(await db.select(db.wishlistItems).get(), isEmpty);
      expect(await db.select(db.achievementUnlocks).get(), isEmpty);
      expect(await db.select(db.savedFilters).get(), isEmpty);
      expect(await db.select(db.plantPhotos).get(), isEmpty);
    });

    test('new app_settings columns use expected defaults', () async {
      final prefs = await repo.getSettings();
      expect(prefs.quietHoursEnabled, isFalse);
      expect(prefs.quietStartHour, 22);
      expect(prefs.quietStartMinute, 0);
      expect(prefs.quietEndHour, 7);
      expect(prefs.quietEndMinute, 0);
      expect(prefs.digestEnabled, isFalse);
      expect(prefs.hemisphere, 'northern');
    });
  });

  group('New v2 table insert/read and constraints', () {
    test('inserts and reads health snapshot linked to plant', () async {
      final plantId = await insertPlant();
      final id = await db.into(db.healthSnapshots).insert(
            HealthSnapshotsCompanion.insert(
              plantId: plantId,
              recordedAt: currentTime,
              scorePercent: 86,
              note: const Value('New frond unfurling'),
            ),
          );

      final row = await (db.select(db.healthSnapshots)
            ..where((t) => t.id.equals(id)))
          .getSingle();
      expect(row.plantId, plantId);
      expect(row.scorePercent, 86);
      expect(row.note, 'New frond unfurling');
    });

    test('plant tag unique index rejects duplicate (plantId, tag)', () async {
      final plantId = await insertPlant();
      await db.into(db.plantTags).insert(
            PlantTagsCompanion.insert(
              plantId: plantId,
              tag: 'tropical',
              createdAt: currentTime,
            ),
          );

      await expectLater(
        db.into(db.plantTags).insert(
              PlantTagsCompanion.insert(
                plantId: plantId,
                tag: 'tropical',
                createdAt: currentTime,
              ),
            ),
        throwsA(isA<Object>()),
      );

      // Same tag on a different plant is permitted.
      final otherId = await insertPlant(name: 'Monstera');
      await db.into(db.plantTags).insert(
            PlantTagsCompanion.insert(
              plantId: otherId,
              tag: 'tropical',
              createdAt: currentTime,
            ),
          );
      expect((await db.select(db.plantTags).get()).length, 2);
    });

    test('inserts and reads wishlist item with default isAcquired false', () async {
      final id = await db.into(db.wishlistItems).insert(
            WishlistItemsCompanion.insert(
              name: 'Calathea orbifolia',
              species: const Value('Goeppertia orbifolia'),
              priority: 'high',
              targetPriceCents: const Value(3200),
              notes: const Value('Check local nursery'),
              createdAt: currentTime,
            ),
          );

      final row = await (db.select(db.wishlistItems)
            ..where((t) => t.id.equals(id)))
          .getSingle();
      expect(row.name, 'Calathea orbifolia');
      expect(row.priority, 'high');
      expect(row.targetPriceCents, 3200);
      expect(row.isAcquired, isFalse);
      expect(row.acquiredAt, isNull);
    });

    test('inserts and reads weather entry', () async {
      final id = await db.into(db.weatherEntries).insert(
            WeatherEntriesCompanion.insert(
              recordedAt: currentTime,
              condition: 'rain',
              tempC: const Value(14.5),
              humidityPct: const Value(82),
              rainfallMm: const Value(6.2),
              note: const Value('Collected rainwater'),
            ),
          );

      final row = await (db.select(db.weatherEntries)
            ..where((t) => t.id.equals(id)))
          .getSingle();
      expect(row.condition, 'rain');
      expect(row.tempC, 14.5);
      expect(row.humidityPct, 82);
      expect(row.rainfallMm, 6.2);
    });

    test('inserts and reads saved filter', () async {
      final id = await db.into(db.savedFilters).insert(
            SavedFiltersCompanion.insert(
              name: 'Sunny living room',
              query: 'ficus',
              room: const Value('Living room'),
              lightLevel: const Value('bright_indirect'),
              sortKey: 'due_soon',
              createdAt: currentTime,
            ),
          );

      final row = await (db.select(db.savedFilters)
            ..where((t) => t.id.equals(id)))
          .getSingle();
      expect(row.name, 'Sunny living room');
      expect(row.query, 'ficus');
      expect(row.room, 'Living room');
      expect(row.sortKey, 'due_soon');
    });

    test('achievement unlock enforces unique achievementKey', () async {
      await db.into(db.achievementUnlocks).insert(
            AchievementUnlocksCompanion.insert(
              achievementKey: 'first_plant',
              unlockedAt: currentTime,
            ),
          );

      await expectLater(
        db.into(db.achievementUnlocks).insert(
              AchievementUnlocksCompanion.insert(
                achievementKey: 'first_plant',
                unlockedAt: currentTime,
              ),
            ),
        throwsA(isA<Object>()),
      );
    });
  });

  group('Foreign keys, cascades, clearAllData, and settings preservation', () {
    test('deleting a plant cascades children and sets propagation parent to null', () async {
      final plantId = await insertPlant(name: 'Pothos');

      await db.into(db.healthSnapshots).insert(
            HealthSnapshotsCompanion.insert(
              plantId: plantId,
              recordedAt: currentTime,
              scorePercent: 90,
            ),
          );
      await db.into(db.plantTags).insert(
            PlantTagsCompanion.insert(
              plantId: plantId,
              tag: 'trailing',
              createdAt: currentTime,
            ),
          );
      await db.into(db.plantPhotos).insert(
            PlantPhotosCompanion.insert(
              plantId: plantId,
              photoPath: '/local/pothos_1.jpg',
              takenAt: currentTime,
            ),
          );
      await db.into(db.fertilizerLogs).insert(
            FertilizerLogsCompanion.insert(
              plantId: plantId,
              appliedAt: currentTime,
              productName: 'Liquid feed',
              concentrationMlPerL: 2.5,
              volumeMl: 500,
            ),
          );
      await db.into(db.lightLogs).insert(
            LightLogsCompanion.insert(
              plantId: plantId,
              recordedAt: currentTime,
              hoursOfLight: 6.5,
            ),
          );
      final incidentId = await db.into(db.pestIncidents).insert(
            PestIncidentsCompanion.insert(
              plantId: plantId,
              detectedAt: currentTime,
              pestName: 'Spider mites',
              severity: 'low',
              status: 'open',
            ),
          );
      await db.into(db.pestTreatments).insert(
            PestTreatmentsCompanion.insert(
              incidentId: incidentId,
              treatedAt: currentTime,
              treatment: 'Soap spray',
            ),
          );
      final propId = await db.into(db.propagations).insert(
            PropagationsCompanion.insert(
              parentPlantId: Value(plantId),
              method: 'water',
              startedAt: currentTime,
              status: 'rooting',
            ),
          );

      await repo.deletePlant(plantId);

      expect(await db.select(db.healthSnapshots).get(), isEmpty);
      expect(await db.select(db.plantTags).get(), isEmpty);
      expect(await db.select(db.plantPhotos).get(), isEmpty);
      expect(await db.select(db.fertilizerLogs).get(), isEmpty);
      expect(await db.select(db.lightLogs).get(), isEmpty);
      expect(await db.select(db.pestIncidents).get(), isEmpty);
      expect(await db.select(db.pestTreatments).get(), isEmpty);

      final prop = await (db.select(db.propagations)
            ..where((t) => t.id.equals(propId)))
          .getSingle();
      expect(prop.parentPlantId, isNull);
      expect(prop.status, 'rooting');
    });

    test('clearAllData empties all v2 tables and optionally resets new settings', () async {
      final plantId = await insertPlant(name: 'Basil');
      final incidentId = await db.into(db.pestIncidents).insert(
            PestIncidentsCompanion.insert(
              plantId: plantId,
              detectedAt: currentTime,
              pestName: 'Aphids',
              severity: 'medium',
              status: 'open',
            ),
          );
      await db.into(db.pestTreatments).insert(
            PestTreatmentsCompanion.insert(
              incidentId: incidentId,
              treatedAt: currentTime,
              treatment: 'Rinse leaves',
            ),
          );
      await db.into(db.healthSnapshots).insert(
            HealthSnapshotsCompanion.insert(
              plantId: plantId,
              recordedAt: currentTime,
              scorePercent: 75,
            ),
          );
      await db.into(db.fertilizerLogs).insert(
            FertilizerLogsCompanion.insert(
              plantId: plantId,
              appliedAt: currentTime,
              productName: 'Fish emulsion',
              concentrationMlPerL: 5.0,
              volumeMl: 250,
            ),
          );
      await db.into(db.lightLogs).insert(
            LightLogsCompanion.insert(
              plantId: plantId,
              recordedAt: currentTime,
              hoursOfLight: 8.0,
            ),
          );
      await db.into(db.plantTags).insert(
            PlantTagsCompanion.insert(
              plantId: plantId,
              tag: 'herb',
              createdAt: currentTime,
            ),
          );
      await db.into(db.plantPhotos).insert(
            PlantPhotosCompanion.insert(
              plantId: plantId,
              photoPath: '/local/basil.jpg',
              takenAt: currentTime,
            ),
          );
      await db.into(db.propagations).insert(
            PropagationsCompanion.insert(
              parentPlantId: Value(plantId),
              method: 'soil',
              startedAt: currentTime,
              status: 'started',
            ),
          );
      await db.into(db.weatherEntries).insert(
            WeatherEntriesCompanion.insert(
              recordedAt: currentTime,
              condition: 'clear',
            ),
          );
      await db.into(db.wishlistItems).insert(
            WishlistItemsCompanion.insert(
              name: 'Rosemary',
              priority: 'low',
              createdAt: currentTime,
            ),
          );
      await db.into(db.achievementUnlocks).insert(
            AchievementUnlocksCompanion.insert(
              achievementKey: 'streak_7',
              unlockedAt: currentTime,
            ),
          );
      await db.into(db.savedFilters).insert(
            SavedFiltersCompanion.insert(
              name: 'Herbs',
              query: 'basil',
              sortKey: 'name_asc',
              createdAt: currentTime,
            ),
          );

      await repo.saveSettings(
        const UserPreferences(
          quietHoursEnabled: true,
          quietStartHour: 23,
          quietStartMinute: 15,
          quietEndHour: 6,
          quietEndMinute: 30,
          digestEnabled: true,
          hemisphere: 'southern',
        ),
      );

      await repo.clearAllData(resetSettings: false);

      expect(await db.select(db.pestTreatments).get(), isEmpty);
      expect(await db.select(db.pestIncidents).get(), isEmpty);
      expect(await db.select(db.healthSnapshots).get(), isEmpty);
      expect(await db.select(db.fertilizerLogs).get(), isEmpty);
      expect(await db.select(db.lightLogs).get(), isEmpty);
      expect(await db.select(db.plantTags).get(), isEmpty);
      expect(await db.select(db.plantPhotos).get(), isEmpty);
      expect(await db.select(db.propagations).get(), isEmpty);
      expect(await db.select(db.weatherEntries).get(), isEmpty);
      expect(await db.select(db.wishlistItems).get(), isEmpty);
      expect(await db.select(db.achievementUnlocks).get(), isEmpty);
      expect(await db.select(db.savedFilters).get(), isEmpty);
      expect(await repo.getAllPlants(), isEmpty);

      final kept = await repo.getSettings();
      expect(kept.quietHoursEnabled, isTrue);
      expect(kept.hemisphere, 'southern');

      await repo.clearAllData(resetSettings: true);
      final reset = await repo.getSettings();
      expect(reset.quietHoursEnabled, isFalse);
      expect(reset.quietStartHour, 22);
      expect(reset.quietStartMinute, 0);
      expect(reset.quietEndHour, 7);
      expect(reset.quietEndMinute, 0);
      expect(reset.digestEnabled, isFalse);
      expect(reset.hemisphere, 'northern');
    });

    test('importBackupJson preserves existing v2 settings columns', () async {
      await repo.saveSettings(
        const UserPreferences(
          themeMode: AppThemeChoice.light,
          unitSystem: UnitSystem.metric,
          quietHoursEnabled: true,
          quietStartHour: 21,
          quietStartMinute: 30,
          quietEndHour: 6,
          quietEndMinute: 45,
          digestEnabled: true,
          hemisphere: 'southern',
        ),
      );
      await insertPlant(name: 'Jade');
      final backupJson = await repo.exportBackupJson();

      final result = await repo.importBackupJson(backupJson);
      expect(result.isValid, isTrue, reason: result.errors.join(', '));

      final prefs = await repo.getSettings();
      expect(prefs.quietHoursEnabled, isTrue);
      expect(prefs.quietStartHour, 21);
      expect(prefs.quietStartMinute, 30);
      expect(prefs.quietEndHour, 6);
      expect(prefs.quietEndMinute, 45);
      expect(prefs.digestEnabled, isTrue);
      expect(prefs.hemisphere, 'southern');
    });

    test('repositoryNow and nullIfBlank expose injected helpers', () {
      expect(repo.repositoryNow(), currentTime);
      expect(repo.nullIfBlank(null), isNull);
      expect(repo.nullIfBlank('   '), isNull);
      expect(repo.nullIfBlank('  oak  '), 'oak');
    });
  });
}
