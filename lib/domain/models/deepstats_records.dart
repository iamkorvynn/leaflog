import 'care_action.dart';

/// Aggregated stats for one room.
class RoomStats {
  const RoomStats({
    required this.room,
    required this.plantCount,
    required this.overdueCount,
    required this.avgHealthPercent,
    required this.actionsLast30Days,
  });

  final String room;
  final int plantCount;
  final int overdueCount;
  final int avgHealthPercent;
  final int actionsLast30Days;
}

/// Aggregated stats for one species label.
class SpeciesStats {
  const SpeciesStats({
    required this.species,
    required this.plantCount,
    required this.avgHealthPercent,
  });

  final String species;
  final int plantCount;
  final int avgHealthPercent;
}

/// One week of adherence: completed vs skipped care.
class AdherencePoint {
  const AdherencePoint({
    required this.weekStart,
    required this.completed,
    required this.skipped,
  });

  final DateTime weekStart;
  final int completed;
  final int skipped;

  int get total => completed + skipped;
  double get adherencePercent =>
      total == 0 ? 100 : completed / total * 100;
}

/// Everything the deep statistics screen renders.
class DeepStatsSummary {
  const DeepStatsSummary({
    required this.rooms,
    required this.species,
    required this.adherence,
    required this.actionMix,
    required this.consistencyScore,
    this.mostCaredPlantName,
    this.leastCaredPlantName,
  });

  final List<RoomStats> rooms;
  final List<SpeciesStats> species;
  final List<AdherencePoint> adherence;

  /// Share of completed actions per type, 0..1.
  final Map<CareActionType, double> actionMix;
  final int consistencyScore;
  final String? mostCaredPlantName;
  final String? leastCaredPlantName;
}
