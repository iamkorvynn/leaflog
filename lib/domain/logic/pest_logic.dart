import 'dart:math' as math;

import '../models/pest_records.dart';
import 'date_utils.dart';

/// Aggregated summary metrics across a collection of pest incidents.
class PestSummary {
  const PestSummary({
    required this.totalCount,
    required this.openCount,
    required this.resolvedCount,
    required this.bySeverity,
    this.averageResolutionDays,
  });

  final int totalCount;
  final int openCount;
  final int resolvedCount;

  /// Counts of incidents grouped by [PestSeverity] (all severities present).
  final Map<PestSeverity, int> bySeverity;

  /// Mean calendar days from detection to resolution across resolved incidents
  /// that carry a `resolvedAt` timestamp, or `null` when none exist.
  final double? averageResolutionDays;
}

/// Pure calculations for pest incidents, treatment cadence, and summaries.
abstract final class PestLogic {
  /// Returns whole calendar days the incident stayed open, clamped to `>= 0`.
  ///
  /// Uses [PestIncidentRecord.resolvedAt] when present, otherwise [now].
  static int daysOpen(
    PestIncidentRecord incident, {
    required DateTime now,
  }) {
    final end = incident.resolvedAt ?? now;
    return math.max(0, LeafDateUtils.daysBetween(incident.detectedAt, end));
  }

  /// Filters and sorts treatments belonging to [incidentId], newest first.
  static List<PestTreatmentRecord> treatmentsForIncident(
    List<PestTreatmentRecord> treatments,
    int incidentId,
  ) {
    final matching = treatments
        .where((t) => t.incidentId == incidentId)
        .toList()
      ..sort((a, b) {
        final cmp = b.treatedAt.compareTo(a.treatedAt);
        if (cmp != 0) return cmp;
        return b.id.compareTo(a.id);
      });
    return matching;
  }

  /// Returns the next due calendar day for treating [incident], or `null`
  /// when the incident is already resolved.
  ///
  /// Anchors from the latest treatment date if one exists, otherwise from
  /// [PestIncidentRecord.detectedAt]. Defaults to the severity's treatment
  /// interval when [intervalDays] is omitted.
  static DateTime? nextTreatmentDue(
    PestIncidentRecord incident,
    List<PestTreatmentRecord> treatments, {
    int? intervalDays,
  }) {
    if (incident.status.isResolved) return null;

    final cadence = intervalDays ?? incident.severity.defaultTreatmentIntervalDays;
    final effectiveCadence = cadence < 1 ? 1 : cadence;
    final matching = treatmentsForIncident(treatments, incident.id);
    final anchor = matching.isNotEmpty
        ? matching.first.treatedAt
        : incident.detectedAt;

    return LeafDateUtils.addDays(
      LeafDateUtils.startOfDay(anchor),
      effectiveCadence,
    );
  }

  /// Returns `true` when [incident] is still open and today is strictly past
  /// [nextTreatmentDue].
  static bool isOverdueForTreatment(
    PestIncidentRecord incident,
    List<PestTreatmentRecord> treatments, {
    required DateTime now,
    int? intervalDays,
  }) {
    final due = nextTreatmentDue(
      incident,
      treatments,
      intervalDays: intervalDays,
    );
    if (due == null) return false;
    return LeafDateUtils.daysBetween(due, now) > 0;
  }

  /// Aggregates open count, resolved count, severity breakdown, and mean
  /// resolution time across [incidents].
  static PestSummary summarizeIncidents(
    List<PestIncidentRecord> incidents, {
    required DateTime now,
  }) {
    final bySeverity = <PestSeverity, int>{
      for (final severity in PestSeverity.values) severity: 0,
    };

    var openCount = 0;
    var resolvedCount = 0;
    var resolutionDaysTotal = 0;
    var resolutionCount = 0;

    for (final incident in incidents) {
      bySeverity[incident.severity] = (bySeverity[incident.severity] ?? 0) + 1;
      if (incident.status.isResolved) {
        resolvedCount += 1;
        if (incident.resolvedAt != null) {
          resolutionDaysTotal += daysOpen(incident, now: now);
          resolutionCount += 1;
        }
      } else {
        openCount += 1;
      }
    }

    return PestSummary(
      totalCount: incidents.length,
      openCount: openCount,
      resolvedCount: resolvedCount,
      bySeverity: bySeverity,
      averageResolutionDays: resolutionCount == 0
          ? null
          : resolutionDaysTotal / resolutionCount,
    );
  }

  /// Sorts incidents with open entries first, ordered by severity descending
  /// then age (oldest `detectedAt` first). Resolved incidents follow, ordered
  /// most recently resolved (or detected) first.
  static List<PestIncidentRecord> sortIncidents(
    List<PestIncidentRecord> incidents,
  ) {
    final sorted = incidents.toList()
      ..sort((a, b) {
        if (a.status.isResolved != b.status.isResolved) {
          return a.status.isResolved ? 1 : -1;
        }

        if (!a.status.isResolved) {
          final severityCmp =
              b.severity.priorityRank.compareTo(a.severity.priorityRank);
          if (severityCmp != 0) return severityCmp;

          final ageCmp = a.detectedAt.compareTo(b.detectedAt);
          if (ageCmp != 0) return ageCmp;

          return a.id.compareTo(b.id);
        }

        final aEnd = a.resolvedAt ?? a.detectedAt;
        final bEnd = b.resolvedAt ?? b.detectedAt;
        final resolvedCmp = bEnd.compareTo(aEnd);
        if (resolvedCmp != 0) return resolvedCmp;

        final severityCmp =
            b.severity.priorityRank.compareTo(a.severity.priorityRank);
        if (severityCmp != 0) return severityCmp;

        return b.id.compareTo(a.id);
      });
    return sorted;
  }

  /// Normalized `0.0..1.0` recovery progress based on status and logged
  /// treatments for this incident.
  static double recoveryProgress(
    PestIncidentRecord incident, {
    List<PestTreatmentRecord> treatments = const [],
  }) {
    if (incident.status.isResolved) return 1.0;

    final double base;
    switch (incident.status) {
      case PestStatus.active:
        base = 0.15;
      case PestStatus.treating:
        base = 0.45;
      case PestStatus.monitoring:
        base = 0.80;
      case PestStatus.resolved:
        return 1.0;
    }

    final loggedCount = treatments
        .where((t) => t.incidentId == incident.id)
        .length;
    final treatmentBoost = math.min(0.12, loggedCount * 0.04);
    return (base + treatmentBoost).clamp(0.0, 0.96);
  }
}
