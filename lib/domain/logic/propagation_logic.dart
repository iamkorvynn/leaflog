import 'dart:math' as math;

import '../models/propagation_records.dart';
import 'date_utils.dart';

/// Aggregated summary metrics across a collection of propagations.
class PropagationSummary {
  const PropagationSummary({
    required this.totalCount,
    required this.activeCount,
    required this.rootedCount,
    required this.pottedCount,
    required this.failedCount,
    required this.overdueCount,
    required this.byStatus,
    required this.byMethod,
    this.successRate,
    this.averageDaysToRoot,
  });

  final int totalCount;
  final int activeCount;
  final int rootedCount;
  final int pottedCount;
  final int failedCount;
  final int overdueCount;

  /// Ratio `0.0..1.0` of rooted/potted outcomes over all decided outcomes
  /// (rooted + potted + failed), or `null` when no outcome is decided yet.
  final double? successRate;

  /// Mean calendar days from `startedAt` to `rootedAt` across records with a
  /// recorded `rootedAt`, or `null` when none exist.
  final double? averageDaysToRoot;

  /// Counts grouped by [PropagationStatus] (all statuses present).
  final Map<PropagationStatus, int> byStatus;

  /// Counts grouped by [PropagationMethod] (all methods present).
  final Map<PropagationMethod, int> byMethod;
}

/// Pure calculations for propagation timing, progress, and summaries.
abstract final class PropagationLogic {
  /// Whole calendar days elapsed since [PropagationRecord.startedAt],
  /// clamped to `>= 0`.
  static int daysSinceStart(
    PropagationRecord record, {
    required DateTime now,
  }) {
    return math.max(0, LeafDateUtils.daysBetween(record.startedAt, now));
  }

  /// Typical calendar days expected before visible roots form for [method].
  static int expectedRootingDays(PropagationMethod method) {
    return method.expectedRootingDays;
  }

  /// Returns `true` when [record] is still awaiting roots and has exceeded
  /// its method's expected rooting duration.
  static bool isOverdueToRoot(
    PropagationRecord record, {
    required DateTime now,
  }) {
    if (!record.status.isActive || record.rootedAt != null) {
      return false;
    }
    return daysSinceStart(record, now: now) >
        expectedRootingDays(record.method);
  }

  /// Ratio `0.0..1.0` of successful propagations (rooted or potted) over all
  /// decided propagations (rooted, potted, or failed), or `null` when none
  /// have reached an outcome yet.
  static double? successRate(List<PropagationRecord> records) {
    var successes = 0;
    var outcomes = 0;
    for (final record in records) {
      if (record.status.isSuccessful) {
        successes += 1;
        outcomes += 1;
      } else if (record.status == PropagationStatus.failed) {
        outcomes += 1;
      }
    }
    if (outcomes == 0) return null;
    return successes / outcomes;
  }

  /// Mean calendar days from `startedAt` to `rootedAt` across records carrying
  /// a `rootedAt` timestamp, or `null` when none exist.
  static double? averageDaysToRoot(List<PropagationRecord> records) {
    var totalDays = 0;
    var count = 0;
    for (final record in records) {
      final rooted = record.rootedAt;
      if (rooted != null) {
        totalDays += math.max(0, LeafDateUtils.daysBetween(record.startedAt, rooted));
        count += 1;
      }
    }
    if (count == 0) return null;
    return totalDays / count;
  }

  /// Normalized `0.0..1.0` lifecycle progress for a given [status].
  static double statusProgress(PropagationStatus status) {
    switch (status) {
      case PropagationStatus.started:
        return 0.20;
      case PropagationStatus.rooting:
        return 0.55;
      case PropagationStatus.rooted:
        return 0.82;
      case PropagationStatus.potted:
        return 1.0;
      case PropagationStatus.failed:
        return 0.0;
    }
  }

  /// Human-readable description of the next expected milestone for [record].
  static String nextMilestone(
    PropagationRecord record, {
    required DateTime now,
  }) {
    final elapsed = daysSinceStart(record, now: now);
    final expected = expectedRootingDays(record.method);
    final remaining = expected - elapsed;

    switch (record.status) {
      case PropagationStatus.started:
        if (remaining > 1) {
          return 'Watch for roots (~$remaining days left)';
        }
        if (remaining == 1) {
          return 'Watch for roots (~1 day left)';
        }
        if (remaining == 0) {
          return 'Expected rooting window reached today';
        }
        final over = -remaining;
        return over == 1
            ? 'Check progress (1 day past estimate)'
            : 'Check progress ($over days past estimate)';
      case PropagationStatus.rooting:
        if (remaining > 1) {
          return 'Keep developing roots (~$remaining days left)';
        }
        if (remaining == 1) {
          return 'Keep developing roots (~1 day left)';
        }
        if (remaining == 0) {
          return 'Ready to check for established roots';
        }
        final over = -remaining;
        return over == 1
            ? 'Roots overdue by 1 day'
            : 'Roots overdue by $over days';
      case PropagationStatus.rooted:
        return 'Ready to pot into soil';
      case PropagationStatus.potted:
        final potted = record.pottedAt;
        if (potted != null) {
          return 'Potted on ${LeafDateUtils.formatShortDate(potted, now: now)}';
        }
        return 'Successfully potted';
      case PropagationStatus.failed:
        return 'Did not root — remove or start a new cutting';
    }
  }

  /// Aggregates counts, overdue tally, success rate, and mean rooting time.
  static PropagationSummary summarize(
    List<PropagationRecord> records, {
    required DateTime now,
  }) {
    final byStatus = <PropagationStatus, int>{
      for (final status in PropagationStatus.values) status: 0,
    };
    final byMethod = <PropagationMethod, int>{
      for (final method in PropagationMethod.values) method: 0,
    };

    var activeCount = 0;
    var rootedCount = 0;
    var pottedCount = 0;
    var failedCount = 0;
    var overdueCount = 0;

    for (final record in records) {
      byStatus[record.status] = (byStatus[record.status] ?? 0) + 1;
      byMethod[record.method] = (byMethod[record.method] ?? 0) + 1;

      switch (record.status) {
        case PropagationStatus.started:
        case PropagationStatus.rooting:
          activeCount += 1;
        case PropagationStatus.rooted:
          rootedCount += 1;
        case PropagationStatus.potted:
          pottedCount += 1;
        case PropagationStatus.failed:
          failedCount += 1;
      }

      if (isOverdueToRoot(record, now: now)) {
        overdueCount += 1;
      }
    }

    return PropagationSummary(
      totalCount: records.length,
      activeCount: activeCount,
      rootedCount: rootedCount,
      pottedCount: pottedCount,
      failedCount: failedCount,
      overdueCount: overdueCount,
      successRate: successRate(records),
      averageDaysToRoot: averageDaysToRoot(records),
      byStatus: byStatus,
      byMethod: byMethod,
    );
  }

  /// Sorts propagations with active entries first (overdue first, then oldest
  /// start date), followed by rooted, potted, and failed (newest first).
  static List<PropagationRecord> sortPropagations(
    List<PropagationRecord> records, {
    required DateTime now,
  }) {
    int groupRank(PropagationStatus status) {
      switch (status) {
        case PropagationStatus.rooting:
        case PropagationStatus.started:
          return 0;
        case PropagationStatus.rooted:
          return 1;
        case PropagationStatus.potted:
          return 2;
        case PropagationStatus.failed:
          return 3;
      }
    }

    final sorted = records.toList()
      ..sort((a, b) {
        final rankCmp = groupRank(a.status).compareTo(groupRank(b.status));
        if (rankCmp != 0) return rankCmp;

        if (a.status.isActive && b.status.isActive) {
          final aOver = isOverdueToRoot(a, now: now);
          final bOver = isOverdueToRoot(b, now: now);
          if (aOver != bOver) return aOver ? -1 : 1;

          final startCmp = a.startedAt.compareTo(b.startedAt);
          if (startCmp != 0) return startCmp;
          return a.id.compareTo(b.id);
        }

        final aAnchor = a.pottedAt ?? a.rootedAt ?? a.startedAt;
        final bAnchor = b.pottedAt ?? b.rootedAt ?? b.startedAt;
        final dateCmp = bAnchor.compareTo(aAnchor);
        if (dateCmp != 0) return dateCmp;
        return b.id.compareTo(a.id);
      });
    return sorted;
  }
}
