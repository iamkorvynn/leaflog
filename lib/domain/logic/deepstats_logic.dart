import '../models/care_action.dart';
import '../models/deepstats_records.dart';
import '../models/plant_records.dart';
import 'date_utils.dart';
import 'stats_calculator.dart';

/// Deep statistics: per-room, per-species, adherence, and consistency.
abstract final class DeepStatsLogic {
  static List<RoomStats> statsByRoom({
    required List<PlantRecord> plants,
    required List<PlantWithSummary> summaries,
    required List<CareLogRecord> logs,
    required DateTime now,
  }) {
    final summaryById = {for (final s in summaries) s.plant.id: s};
    final since = LeafDateUtils.addDays(now, -29);
    final byRoom = <String, List<PlantRecord>>{};
    for (final plant in plants.where((p) => !p.isArchived)) {
      byRoom.putIfAbsent(plant.displayRoom, () => []).add(plant);
    }
    final result = <RoomStats>[];
    for (final entry in byRoom.entries) {
      final ids = entry.value.map((p) => p.id).toSet();
      final health = entry.value
          .map((p) => summaryById[p.id]?.healthScore ?? 1.0)
          .toList();
      result.add(RoomStats(
        room: entry.key,
        plantCount: entry.value.length,
        overdueCount: entry.value.fold(
          0,
          (sum, p) => sum + (summaryById[p.id]?.overdueCount ?? 0),
        ),
        avgHealthPercent: health.isEmpty
            ? 100
            : (health.reduce((a, b) => a + b) / health.length * 100)
                .round(),
        actionsLast30Days: logs
            .where((l) =>
                !l.wasSkipped &&
                ids.contains(l.plantId) &&
                !LeafDateUtils.startOfDay(l.performedAt).isBefore(since))
            .length,
      ));
    }
    result.sort((a, b) {
      final byCount = b.plantCount.compareTo(a.plantCount);
      return byCount != 0 ? byCount : a.room.compareTo(b.room);
    });
    return result;
  }

  static List<SpeciesStats> statsBySpecies({
    required List<PlantRecord> plants,
    required List<PlantWithSummary> summaries,
  }) {
    final summaryById = {for (final s in summaries) s.plant.id: s};
    final bySpecies = <String, List<PlantRecord>>{};
    for (final plant in plants.where((p) => !p.isArchived)) {
      final species = (plant.species?.trim().isNotEmpty ?? false)
          ? plant.species!.trim()
          : 'Unspecified';
      bySpecies.putIfAbsent(species, () => []).add(plant);
    }
    final result = bySpecies.entries.map((entry) {
      final health = entry.value
          .map((p) => summaryById[p.id]?.healthScore ?? 1.0)
          .toList();
      return SpeciesStats(
        species: entry.key,
        plantCount: entry.value.length,
        avgHealthPercent:
            (health.reduce((a, b) => a + b) / health.length * 100).round(),
      );
    }).toList()
      ..sort((a, b) {
        final byCount = b.plantCount.compareTo(a.plantCount);
        return byCount != 0 ? byCount : a.species.compareTo(b.species);
      });
    return result;
  }

  /// Weekly completed/skipped buckets for the last [weeks] ISO weeks.
  static List<AdherencePoint> adherenceTrend(
    List<CareLogRecord> logs, {
    required DateTime now,
    int weeks = 8,
  }) {
    final safeWeeks = weeks < 1 ? 1 : weeks;
    final thisWeek = LeafDateUtils.isoWeekStart(now);
    return [
      for (var i = safeWeeks - 1; i >= 0; i--)
        () {
          final start = LeafDateUtils.addDays(thisWeek, -7 * i);
          final end = LeafDateUtils.addDays(start, 7);
          var completed = 0;
          var skipped = 0;
          for (final log in logs) {
            final day = LeafDateUtils.startOfDay(log.performedAt);
            if (!day.isBefore(start) && day.isBefore(end)) {
              if (log.wasSkipped) {
                skipped++;
              } else {
                completed++;
              }
            }
          }
          return AdherencePoint(
            weekStart: start,
            completed: completed,
            skipped: skipped,
          );
        }(),
    ];
  }

  static Map<CareActionType, double> actionMixPercent(
    List<CareLogRecord> logs,
  ) {
    final counts = StatsCalculator.countByAction(logs);
    final total = counts.values.fold(0, (a, b) => a + b);
    if (total == 0) return const {};
    return counts.map((action, count) => MapEntry(action, count / total));
  }

  /// 0–100 score blending recent active days and skip ratio.
  ///
  /// Active-day component: share of the last 14 days with any completed
  /// care. Reliability component: completed / (completed + skipped).
  /// Weighted 60/40. No logs at all scores 0.
  static int careConsistencyScore(
    List<CareLogRecord> logs, {
    required DateTime now,
  }) {
    if (logs.isEmpty) return 0;
    final since = LeafDateUtils.addDays(now, -13);
    final activeDays = <DateTime>{};
    var completed = 0;
    var skipped = 0;
    for (final log in logs) {
      final day = LeafDateUtils.startOfDay(log.performedAt);
      if (log.wasSkipped) {
        skipped++;
      } else {
        completed++;
        if (!day.isBefore(since) &&
            !day.isAfter(LeafDateUtils.startOfDay(now))) {
          activeDays.add(day);
        }
      }
    }
    if (completed == 0) return 0;
    final activeShare = activeDays.length / 14;
    final reliability = completed / (completed + skipped);
    return ((activeShare * 0.6 + reliability * 0.4) * 100).round();
  }

  static ({String? most, String? least}) caredExtremes({
    required List<PlantRecord> plants,
    required List<CareLogRecord> logs,
  }) {
    final active = plants.where((p) => !p.isArchived).toList();
    if (active.isEmpty) return (most: null, least: null);
    final counts = <int, int>{for (final p in active) p.id: 0};
    for (final log in logs) {
      if (!log.wasSkipped && counts.containsKey(log.plantId)) {
        counts[log.plantId] = counts[log.plantId]! + 1;
      }
    }
    final sorted = active.toList()
      ..sort((a, b) => counts[b.id]!.compareTo(counts[a.id]!));
    return (
      most: counts[sorted.first.id]! > 0 ? sorted.first.name : null,
      least: sorted.length > 1 ? sorted.last.name : null,
    );
  }

  static DeepStatsSummary summarize({
    required List<PlantRecord> plants,
    required List<PlantWithSummary> summaries,
    required List<CareLogRecord> logs,
    required DateTime now,
  }) {
    final extremes = caredExtremes(plants: plants, logs: logs);
    return DeepStatsSummary(
      rooms: statsByRoom(
        plants: plants,
        summaries: summaries,
        logs: logs,
        now: now,
      ),
      species: statsBySpecies(plants: plants, summaries: summaries),
      adherence: adherenceTrend(logs, now: now),
      actionMix: actionMixPercent(logs),
      consistencyScore: careConsistencyScore(logs, now: now),
      mostCaredPlantName: extremes.most,
      leastCaredPlantName: extremes.least,
    );
  }
}
