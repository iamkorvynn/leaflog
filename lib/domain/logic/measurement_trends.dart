import '../models/plant_records.dart';
import 'date_utils.dart';

/// Direction of a measured growth metric.
enum TrendDirection {
  growing,
  steady,
  declining,
  insufficient;

  String get label {
    switch (this) {
      case TrendDirection.growing:
        return 'Growing';
      case TrendDirection.steady:
        return 'Steady';
      case TrendDirection.declining:
        return 'Declining';
      case TrendDirection.insufficient:
        return 'Needs 2+ entries';
    }
  }
}

/// Summary statistics and trend for a numeric measurement series.
class NumericTrend {
  const NumericTrend({
    required this.sampleCount,
    required this.direction,
    this.earliest,
    this.latest,
    this.min,
    this.max,
    this.delta,
    this.percentChange,
    this.ratePerWeek,
  });

  final int sampleCount;
  final TrendDirection direction;
  final double? earliest;
  final double? latest;
  final double? min;
  final double? max;
  final double? delta;
  final double? percentChange;
  final double? ratePerWeek;

  static const empty = NumericTrend(
    sampleCount: 0,
    direction: TrendDirection.insufficient,
  );
}

/// Combined trend snapshot for a plant's growth notes.
class GrowthTrendSummary {
  const GrowthTrendSummary({
    required this.totalEntries,
    required this.heightTrend,
    required this.leafTrend,
    this.lastRecordedAt,
  });

  final int totalEntries;
  final NumericTrend heightTrend;
  final NumericTrend leafTrend;
  final DateTime? lastRecordedAt;
}

/// Pure trend calculations over dated [GrowthNoteRecord] entries.
abstract final class MeasurementTrends {
  static GrowthTrendSummary summarize(List<GrowthNoteRecord> notes) {
    if (notes.isEmpty) {
      return const GrowthTrendSummary(
        totalEntries: 0,
        heightTrend: NumericTrend.empty,
        leafTrend: NumericTrend.empty,
      );
    }

    final sorted = notes.toList()
      ..sort((a, b) => a.recordedAt.compareTo(b.recordedAt));

    final heightPoints = <({DateTime at, double value})>[];
    final leafPoints = <({DateTime at, double value})>[];

    for (final note in sorted) {
      if (note.heightCm != null) {
        heightPoints.add((at: note.recordedAt, value: note.heightCm!));
      }
      if (note.leafCount != null) {
        leafPoints.add((at: note.recordedAt, value: note.leafCount!.toDouble()));
      }
    }

    return GrowthTrendSummary(
      totalEntries: notes.length,
      heightTrend: _computeTrend(heightPoints, steadyThreshold: 0.2),
      leafTrend: _computeTrend(leafPoints, steadyThreshold: 0.5),
      lastRecordedAt: sorted.last.recordedAt,
    );
  }

  static NumericTrend _computeTrend(
    List<({DateTime at, double value})> points, {
    required double steadyThreshold,
  }) {
    if (points.isEmpty) return NumericTrend.empty;

    var minVal = points.first.value;
    var maxVal = points.first.value;
    for (final p in points) {
      if (p.value < minVal) minVal = p.value;
      if (p.value > maxVal) maxVal = p.value;
    }

    final earliest = points.first.value;
    final latest = points.last.value;

    if (points.length < 2) {
      return NumericTrend(
        sampleCount: 1,
        direction: TrendDirection.insufficient,
        earliest: earliest,
        latest: latest,
        min: minVal,
        max: maxVal,
      );
    }

    final delta = latest - earliest;
    final pct = earliest != 0 ? (delta / earliest) * 100.0 : null;
    final spanDays = LeafDateUtils.daysBetween(points.first.at, points.last.at);
    final ratePerWeek = spanDays > 0 ? (delta / spanDays) * 7.0 : null;

    final TrendDirection direction;
    if (delta.abs() <= steadyThreshold) {
      direction = TrendDirection.steady;
    } else if (delta > 0) {
      direction = TrendDirection.growing;
    } else {
      direction = TrendDirection.declining;
    }

    return NumericTrend(
      sampleCount: points.length,
      direction: direction,
      earliest: earliest,
      latest: latest,
      min: minVal,
      max: maxVal,
      delta: delta,
      percentChange: pct,
      ratePerWeek: ratePerWeek,
    );
  }
}
