import 'dart:math' as math;

import '../models/health_records.dart';
import '../models/plant_records.dart';
import 'date_utils.dart';

/// Direction of change between the two most recent health snapshots.
enum HealthTrendDirection {
  up,
  down,
  flat;

  String get label {
    switch (this) {
      case HealthTrendDirection.up:
        return 'Improving';
      case HealthTrendDirection.down:
        return 'Declining';
      case HealthTrendDirection.flat:
        return 'Steady';
    }
  }
}

/// Score delta and direction comparing the latest snapshot to the previous one.
class HealthTrend {
  const HealthTrend({
    required this.direction,
    required this.delta,
    required this.previousScore,
    required this.latestScore,
  });

  final HealthTrendDirection direction;
  final int delta;
  final int previousScore;
  final int latestScore;
}

/// Aggregated overview for a list of health snapshots.
class HealthSummary {
  const HealthSummary({
    required this.count,
    this.averageScore,
    this.latest,
    this.bestScore,
    this.worstScore,
    this.trend,
    this.grade,
    this.daysSinceLastSnapshot,
    required this.needsSnapshot,
  });

  final int count;
  final double? averageScore;
  final HealthSnapshotRecord? latest;
  final int? bestScore;
  final int? worstScore;
  final HealthTrend? trend;
  final HealthGrade? grade;
  final int? daysSinceLastSnapshot;
  final bool needsSnapshot;
}

/// Pure calculators for plant health scores, grades, trends, and summaries.
abstract final class HealthLogic {
  static const int defaultTrendDeadband = 2;
  static const int defaultStaleAfterDays = 14;

  /// Clamps a percentage score into the valid 0–100 range.
  static int clampScore(int score) => score.clamp(0, 100);

  /// Maps a 0–100 score to its qualitative [HealthGrade].
  static HealthGrade gradeForScore(int score) {
    final clamped = clampScore(score);
    if (clamped >= 85) return HealthGrade.thriving;
    if (clamped >= 70) return HealthGrade.healthy;
    if (clamped >= 50) return HealthGrade.watch;
    if (clamped >= 30) return HealthGrade.struggling;
    return HealthGrade.critical;
  }

  /// Converts a [PlantWithSummary.healthScore] (0.0–1.0) into a 0–100 integer.
  static int scoreFromSummary(PlantWithSummary summary) {
    return clampScore((summary.healthScore * 100).round());
  }

  /// Returns snapshots sorted oldest-first (tie-breaking by [HealthSnapshotRecord.id]).
  static List<HealthSnapshotRecord> sortChronological(
    List<HealthSnapshotRecord> snapshots,
  ) {
    final sorted = snapshots.toList()
      ..sort((a, b) {
        final cmp = a.recordedAt.compareTo(b.recordedAt);
        if (cmp != 0) return cmp;
        return a.id.compareTo(b.id);
      });
    return sorted;
  }

  /// Returns snapshots sorted newest-first (tie-breaking by [HealthSnapshotRecord.id]).
  static List<HealthSnapshotRecord> sortNewestFirst(
    List<HealthSnapshotRecord> snapshots,
  ) {
    final sorted = snapshots.toList()
      ..sort((a, b) {
        final cmp = b.recordedAt.compareTo(a.recordedAt);
        if (cmp != 0) return cmp;
        return b.id.compareTo(a.id);
      });
    return sorted;
  }

  /// Computes the delta and direction between the two most recent snapshots.
  ///
  /// Uses a symmetric [deadband] (default 2 points) within which changes are
  /// considered [HealthTrendDirection.flat]. Returns `null` when fewer than
  /// two snapshots exist.
  static HealthTrend? trend(
    List<HealthSnapshotRecord> snapshots, {
    int deadband = defaultTrendDeadband,
  }) {
    if (snapshots.length < 2) return null;
    final sorted = sortChronological(snapshots);
    final previous = clampScore(sorted[sorted.length - 2].scorePercent);
    final latest = clampScore(sorted.last.scorePercent);
    final delta = latest - previous;
    final threshold = deadband < 0 ? 0 : deadband;

    final HealthTrendDirection direction;
    if (delta.abs() <= threshold) {
      direction = HealthTrendDirection.flat;
    } else if (delta > 0) {
      direction = HealthTrendDirection.up;
    } else {
      direction = HealthTrendDirection.down;
    }

    return HealthTrend(
      direction: direction,
      delta: delta,
      previousScore: previous,
      latestScore: latest,
    );
  }

  /// Mean score across [snapshots], or `null` when empty.
  static double? averageScore(List<HealthSnapshotRecord> snapshots) {
    if (snapshots.isEmpty) return null;
    var sum = 0;
    for (final s in snapshots) {
      sum += clampScore(s.scorePercent);
    }
    return sum / snapshots.length;
  }

  /// Highest score across [snapshots], or `null` when empty.
  static int? bestScore(List<HealthSnapshotRecord> snapshots) {
    if (snapshots.isEmpty) return null;
    var best = clampScore(snapshots.first.scorePercent);
    for (final s in snapshots.skip(1)) {
      final score = clampScore(s.scorePercent);
      if (score > best) best = score;
    }
    return best;
  }

  /// Lowest score across [snapshots], or `null` when empty.
  static int? worstScore(List<HealthSnapshotRecord> snapshots) {
    if (snapshots.isEmpty) return null;
    var worst = clampScore(snapshots.first.scorePercent);
    for (final s in snapshots.skip(1)) {
      final score = clampScore(s.scorePercent);
      if (score < worst) worst = score;
    }
    return worst;
  }

  /// Mean of the most recent [window] snapshots in chronological order.
  ///
  /// Returns `null` when [snapshots] is empty or [window] is less than 1.
  static double? movingAverage(
    List<HealthSnapshotRecord> snapshots, {
    int window = 3,
  }) {
    if (snapshots.isEmpty || window < 1) return null;
    final sorted = sortChronological(snapshots);
    final start = math.max(0, sorted.length - window);
    var sum = 0;
    final count = sorted.length - start;
    for (var i = start; i < sorted.length; i++) {
      sum += clampScore(sorted[i].scorePercent);
    }
    return sum / count;
  }

  /// Whole calendar days elapsed since the latest snapshot, clamped at 0.
  ///
  /// Returns `null` when [snapshots] is empty.
  static int? daysSinceLastSnapshot(
    List<HealthSnapshotRecord> snapshots, {
    required DateTime now,
  }) {
    if (snapshots.isEmpty) return null;
    final sorted = sortChronological(snapshots);
    final diff = LeafDateUtils.daysBetween(sorted.last.recordedAt, now);
    return math.max(0, diff);
  }

  /// Returns `true` if no snapshots exist or the latest is older than
  /// [staleAfterDays] (default 14 days).
  static bool needsSnapshot(
    List<HealthSnapshotRecord> snapshots, {
    required DateTime now,
    int staleAfterDays = defaultStaleAfterDays,
  }) {
    final days = daysSinceLastSnapshot(snapshots, now: now);
    if (days == null) return true;
    return days > staleAfterDays;
  }

  /// Computes a full [HealthSummary] across [snapshots].
  static HealthSummary summarize(
    List<HealthSnapshotRecord> snapshots, {
    required DateTime now,
    int deadband = defaultTrendDeadband,
    int staleAfterDays = defaultStaleAfterDays,
  }) {
    if (snapshots.isEmpty) {
      return const HealthSummary(
        count: 0,
        needsSnapshot: true,
      );
    }

    final sorted = sortChronological(snapshots);
    final latest = sorted.last;
    final daysSince = math.max(
      0,
      LeafDateUtils.daysBetween(latest.recordedAt, now),
    );

    return HealthSummary(
      count: sorted.length,
      averageScore: averageScore(sorted),
      latest: latest,
      bestScore: bestScore(sorted),
      worstScore: worstScore(sorted),
      trend: trend(sorted, deadband: deadband),
      grade: gradeForScore(latest.scorePercent),
      daysSinceLastSnapshot: daysSince,
      needsSnapshot: daysSince > staleAfterDays,
    );
  }
}
