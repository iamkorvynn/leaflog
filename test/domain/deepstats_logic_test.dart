import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/deepstats_logic.dart';
import 'package:leaflog/domain/logic/schedule_calculator.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';

PlantRecord _plant(int id, String name, {String? room, String? species}) =>
    PlantRecord(
      id: id,
      name: name,
      room: room,
      species: species,
      lightLevel: LightLevel.medium,
      waterIntervalDays: 7,
      createdAt: DateTime(2026, 12, 1),
      updatedAt: DateTime(2026, 12, 1),
    );

PlantWithSummary _summary(PlantRecord plant, double health) =>
    PlantWithSummary(
      plant: plant,
      schedules: const [],
      primaryStatus: DueStatus.upcoming,
      nextWaterDue: null,
      healthScore: health,
      overdueCount: 0,
      dueTodayCount: 0,
    );

CareLogRecord _log(int id, int plantId, DateTime at,
        {bool skipped = false,
        CareActionType action = CareActionType.water}) =>
    CareLogRecord(
      id: id,
      plantId: plantId,
      actionType: action,
      performedAt: at,
      wasSkipped: skipped,
    );

void main() {
  final now = DateTime(2026, 12, 24, 9); // Thursday
  final fern = _plant(1, 'Fern', room: 'Bath', species: 'Nephrolepis');
  final ivy = _plant(2, 'Ivy', room: 'Bath');
  final palm = _plant(3, 'Palm', room: 'Kitchen', species: 'Areca');

  test('statsByRoom groups, averages health, counts recent actions', () {
    final rooms = DeepStatsLogic.statsByRoom(
      plants: [fern, ivy, palm],
      summaries: [_summary(fern, 0.8), _summary(ivy, 1.0), _summary(palm, 0.5)],
      logs: [_log(1, 1, now), _log(2, 3, DateTime(2026, 10, 1))],
      now: now,
    );
    expect(rooms.first.room, 'Bath');
    expect(rooms.first.plantCount, 2);
    expect(rooms.first.avgHealthPercent, 90);
    expect(rooms.first.actionsLast30Days, 1);
    expect(rooms.last.actionsLast30Days, 0);
  });

  test('statsBySpecies buckets unspecified species', () {
    final species = DeepStatsLogic.statsBySpecies(
      plants: [fern, ivy, palm],
      summaries: [_summary(fern, 1), _summary(ivy, 0.6), _summary(palm, 1)],
    );
    expect(species.map((s) => s.species),
        containsAll(['Nephrolepis', 'Unspecified', 'Areca']));
  });

  test('adherenceTrend buckets by ISO week', () {
    final points = DeepStatsLogic.adherenceTrend(
      [
        _log(1, 1, DateTime(2026, 12, 24)),
        _log(2, 1, DateTime(2026, 12, 23), skipped: true),
        _log(3, 1, DateTime(2026, 12, 15)),
      ],
      now: now,
      weeks: 2,
    );
    expect(points.length, 2);
    expect(points.last.completed, 1);
    expect(points.last.skipped, 1);
    expect(points.last.adherencePercent, 50);
    expect(points.first.completed, 1);
  });

  test('actionMixPercent shares sum to one', () {
    final mix = DeepStatsLogic.actionMixPercent([
      _log(1, 1, now),
      _log(2, 1, now),
      _log(3, 1, now, action: CareActionType.mist),
      _log(4, 1, now, skipped: true),
    ]);
    expect(mix[CareActionType.water], closeTo(2 / 3, 0.001));
    expect(mix.values.fold(0.0, (a, b) => a + b), closeTo(1, 0.001));
    expect(DeepStatsLogic.actionMixPercent(const []), isEmpty);
  });

  test('consistency score rewards active, reliable care', () {
    expect(DeepStatsLogic.careConsistencyScore(const [], now: now), 0);
    final daily = [
      for (var i = 0; i < 14; i++)
        _log(i + 1, 1, now.subtract(Duration(days: i))),
    ];
    expect(DeepStatsLogic.careConsistencyScore(daily, now: now), 100);
    final skipHeavy = [
      _log(1, 1, now),
      _log(2, 1, now, skipped: true),
      _log(3, 1, now, skipped: true),
      _log(4, 1, now, skipped: true),
    ];
    expect(DeepStatsLogic.careConsistencyScore(skipHeavy, now: now),
        lessThan(40));
  });

  test('caredExtremes finds most and least cared plants', () {
    final extremes = DeepStatsLogic.caredExtremes(
      plants: [fern, ivy, palm],
      logs: [_log(1, 1, now), _log(2, 1, now), _log(3, 2, now)],
    );
    expect(extremes.most, 'Fern');
    expect(extremes.least, 'Palm');
    expect(
      DeepStatsLogic.caredExtremes(plants: const [], logs: const []).most,
      isNull,
    );
  });

  test('summarize assembles everything (with real schedule summaries)', () {
    final summaries = [fern, ivy]
        .map((p) => ScheduleCalculator.summarizePlant(p, const [], now: now))
        .toList();
    final summary = DeepStatsLogic.summarize(
      plants: [fern, ivy],
      summaries: summaries,
      logs: [_log(1, 1, now)],
      now: now,
    );
    expect(summary.rooms.single.room, 'Bath');
    expect(summary.adherence.length, 8);
    expect(summary.mostCaredPlantName, 'Fern');
  });
}
