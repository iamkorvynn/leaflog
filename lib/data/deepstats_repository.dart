import '../domain/logic/deepstats_logic.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/models/deepstats_records.dart';
import 'leaflog_repository.dart';

/// Repository extension computing deep statistics from stored records.
extension DeepStatsRepositoryExtension on LeafLogRepository {
  Future<DeepStatsSummary> deepStatsSummary() async {
    final plants = await getAllPlants();
    final schedules = await watchSchedules().first;
    final logs = await watchLogs().first;
    final now = repositoryNow();
    final summaries = plants
        .map((p) => ScheduleCalculator.summarizePlant(p, schedules, now: now))
        .toList();
    return DeepStatsLogic.summarize(
      plants: plants,
      summaries: summaries,
      logs: logs,
      now: now,
    );
  }

  /// Recomputes whenever care logs change.
  Stream<DeepStatsSummary> watchDeepStats() {
    return watchLogs().asyncMap((_) => deepStatsSummary());
  }
}
