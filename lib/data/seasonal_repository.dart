import 'package:drift/drift.dart';

import '../domain/logic/seasonal_logic.dart';
import '../domain/models/care_action.dart';
import '../domain/models/light_level.dart';
import '../domain/models/plant_records.dart';
import '../domain/models/seasonal_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for seasonal care preferences and forward schedules.
extension SeasonalRepositoryExtension on LeafLogRepository {
  /// Reads the user's configured [Hemisphere], defaulting to northern.
  Future<Hemisphere> getHemisphere() async {
    final prefs = await getSettings();
    return Hemisphere.tryParse(prefs.hemisphere) ?? Hemisphere.northern;
  }

  /// Persists the user's [hemisphere] preference via `saveSettings`.
  Future<void> setHemisphere(Hemisphere hemisphere) async {
    final prefs = await getSettings();
    await saveSettings(prefs.copyWith(hemisphere: hemisphere.storageKey));
  }

  /// Reactively emits the user's configured [Hemisphere].
  Stream<Hemisphere> watchHemisphere() => watchSettings().map(
    (prefs) => Hemisphere.tryParse(prefs.hemisphere) ?? Hemisphere.northern,
  );

  /// Queries plants and schedules directly from the database and computes
  /// upcoming seasonal care tasks within [daysAhead] days.
  Future<List<SeasonalTask>> upcomingTasks({
    int daysAhead = 60,
    Hemisphere? hemisphere,
    int? plantId,
  }) async {
    final resolvedHemisphere = hemisphere ?? await getHemisphere();
    final now = repositoryNow();

    final plantQuery = db.select(db.plants);
    if (plantId != null) {
      plantQuery.where((t) => t.id.equals(plantId));
    } else {
      plantQuery.orderBy([(t) => OrderingTerm.asc(t.name)]);
    }

    final scheduleQuery = db.select(db.careSchedules);
    if (plantId != null) {
      scheduleQuery.where((t) => t.plantId.equals(plantId));
    }

    final plantRows = await plantQuery.get();
    final scheduleRows = await scheduleQuery.get();

    final plants = plantRows.map(_mapSeasonalPlant).toList();
    final schedules = scheduleRows.map(_mapSeasonalSchedule).toList();

    return SeasonalLogic.upcomingSeasonalTasks(
      plants,
      schedules,
      now: now,
      hemisphere: resolvedHemisphere,
      daysAhead: daysAhead,
    );
  }
}

PlantRecord _mapSeasonalPlant(Plant row) => PlantRecord(
  id: row.id,
  name: row.name,
  species: row.species,
  room: row.room,
  lightLevel: LightLevel.tryParse(row.lightLevel) ?? LightLevel.medium,
  waterIntervalDays: row.waterIntervalDays,
  fertilizeIntervalDays: row.fertilizeIntervalDays,
  pruneIntervalDays: row.pruneIntervalDays,
  mistIntervalDays: row.mistIntervalDays,
  targetTempC: row.targetTempC,
  targetHumidityPct: row.targetHumidityPct,
  photoPath: row.photoPath,
  notes: row.notes,
  lastWateredAt: row.lastWateredAt,
  lastFertilizedAt: row.lastFertilizedAt,
  lastPrunedAt: row.lastPrunedAt,
  lastMistedAt: row.lastMistedAt,
  isArchived: row.isArchived,
  createdAt: row.createdAt,
  updatedAt: row.updatedAt,
);

CareScheduleRecord _mapSeasonalSchedule(CareSchedule row) => CareScheduleRecord(
  id: row.id,
  plantId: row.plantId,
  actionType: CareActionType.tryParse(row.actionType) ?? CareActionType.water,
  intervalDays: row.intervalDays,
  lastCompletedAt: row.lastCompletedAt,
  nextDueAt: row.nextDueAt,
  snoozedUntil: row.snoozedUntil,
  isEnabled: row.isEnabled,
);
