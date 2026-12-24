import 'care_action.dart';
import 'due_status.dart';
import 'light_level.dart';

/// Immutable domain representation of a user's plant.
class PlantRecord {
  const PlantRecord({
    required this.id,
    required this.name,
    this.species,
    this.room,
    required this.lightLevel,
    required this.waterIntervalDays,
    this.fertilizeIntervalDays,
    this.pruneIntervalDays,
    this.mistIntervalDays,
    this.targetTempC,
    this.targetHumidityPct,
    this.photoPath,
    this.notes,
    this.lastWateredAt,
    this.lastFertilizedAt,
    this.lastPrunedAt,
    this.lastMistedAt,
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String? species;
  final String? room;
  final LightLevel lightLevel;
  final int waterIntervalDays;
  final int? fertilizeIntervalDays;
  final int? pruneIntervalDays;
  final int? mistIntervalDays;
  final double? targetTempC;
  final int? targetHumidityPct;
  final String? photoPath;
  final String? notes;
  final DateTime? lastWateredAt;
  final DateTime? lastFertilizedAt;
  final DateTime? lastPrunedAt;
  final DateTime? lastMistedAt;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;

  String get displayRoom =>
      (room == null || room!.trim().isEmpty) ? 'Unassigned' : room!.trim();
}

/// Immutable domain representation of a care schedule row.
class CareScheduleRecord {
  const CareScheduleRecord({
    required this.id,
    required this.plantId,
    required this.actionType,
    required this.intervalDays,
    this.lastCompletedAt,
    required this.nextDueAt,
    this.snoozedUntil,
    this.isEnabled = true,
  });

  final int id;
  final int plantId;
  final CareActionType actionType;
  final int intervalDays;
  final DateTime? lastCompletedAt;
  final DateTime nextDueAt;
  final DateTime? snoozedUntil;
  final bool isEnabled;
}

/// Immutable domain representation of a logged care event.
class CareLogRecord {
  const CareLogRecord({
    required this.id,
    required this.plantId,
    required this.actionType,
    required this.performedAt,
    this.notes,
    this.wasSkipped = false,
    this.previousDueAt,
    this.previousLastCompletedAt,
  });

  final int id;
  final int plantId;
  final CareActionType actionType;
  final DateTime performedAt;
  final String? notes;
  final bool wasSkipped;
  final DateTime? previousDueAt;
  final DateTime? previousLastCompletedAt;
}

/// Immutable domain representation of a dated growth measurement or note.
class GrowthNoteRecord {
  const GrowthNoteRecord({
    required this.id,
    required this.plantId,
    required this.recordedAt,
    this.heightCm,
    this.leafCount,
    this.note,
  });

  final int id;
  final int plantId;
  final DateTime recordedAt;
  final double? heightCm;
  final int? leafCount;
  final String? note;
}

/// Enriched care task pairing a schedule with its owning plant and status.
class ScheduledTask {
  const ScheduledTask({
    required this.plant,
    required this.schedule,
    required this.status,
    required this.effectiveDueDate,
    required this.overdueDays,
    required this.daysUntilDue,
  });

  final PlantRecord plant;
  final CareScheduleRecord schedule;
  final DueStatus status;
  final DateTime effectiveDueDate;
  final int overdueDays;
  final int daysUntilDue;
}

/// Plant combined with its schedules and computed summary metrics.
class PlantWithSummary {
  const PlantWithSummary({
    required this.plant,
    required this.schedules,
    required this.primaryStatus,
    required this.nextWaterDue,
    required this.healthScore,
    required this.overdueCount,
    required this.dueTodayCount,
  });

  final PlantRecord plant;
  final List<CareScheduleRecord> schedules;
  final DueStatus primaryStatus;
  final DateTime? nextWaterDue;

  /// Normalized 0.0..1.0 health/on-track score based on schedule adherence.
  final double healthScore;
  final int overdueCount;
  final int dueTodayCount;
}
