/// Dilution strength preset used when mixing liquid fertilizer.
enum FertilizerStrength {
  quarter,
  half,
  full,
  doubleStrength;

  /// Persisted storage key for this strength.
  String get storageKey {
    switch (this) {
      case FertilizerStrength.quarter:
        return 'quarter';
      case FertilizerStrength.half:
        return 'half';
      case FertilizerStrength.full:
        return 'full';
      case FertilizerStrength.doubleStrength:
        return 'double';
    }
  }

  /// Human-readable label for display in chips and summaries.
  String get label {
    switch (this) {
      case FertilizerStrength.quarter:
        return 'Quarter';
      case FertilizerStrength.half:
        return 'Half';
      case FertilizerStrength.full:
        return 'Full';
      case FertilizerStrength.doubleStrength:
        return 'Double';
    }
  }

  /// Compact fraction/multiplier label.
  String get multiplierLabel {
    switch (this) {
      case FertilizerStrength.quarter:
        return '¼×';
      case FertilizerStrength.half:
        return '½×';
      case FertilizerStrength.full:
        return '1×';
      case FertilizerStrength.doubleStrength:
        return '2×';
    }
  }

  /// Numeric factor applied to the base label concentration.
  double get multiplier {
    switch (this) {
      case FertilizerStrength.quarter:
        return 0.25;
      case FertilizerStrength.half:
        return 0.5;
      case FertilizerStrength.full:
        return 1.0;
      case FertilizerStrength.doubleStrength:
        return 2.0;
    }
  }

  static FertilizerStrength fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    switch (normalized) {
      case 'quarter':
        return FertilizerStrength.quarter;
      case 'half':
        return FertilizerStrength.half;
      case 'full':
        return FertilizerStrength.full;
      case 'double':
      case 'doublestrength':
        return FertilizerStrength.doubleStrength;
      default:
        throw FormatException('Unknown fertilizer strength: "$raw"');
    }
  }

  static FertilizerStrength? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Immutable domain representation of a logged fertilizer application.
///
/// [concentrationMlPerL] is the applied concentrate ratio in mL per liter of
/// water, and [volumeMl] is the total diluted mix volume applied in mL.
class FertilizerLogRecord {
  const FertilizerLogRecord({
    required this.id,
    required this.plantId,
    required this.appliedAt,
    required this.productName,
    required this.concentrationMlPerL,
    required this.volumeMl,
    this.nitrogenPct,
    this.phosphorusPct,
    this.potassiumPct,
    this.note,
  });

  final int id;
  final int plantId;
  final DateTime appliedAt;
  final String productName;
  final double concentrationMlPerL;
  final double volumeMl;
  final double? nitrogenPct;
  final double? phosphorusPct;
  final double? potassiumPct;
  final String? note;

  /// True when at least one N-P-K percentage was recorded.
  bool get hasNpk =>
      nitrogenPct != null || phosphorusPct != null || potassiumPct != null;

  /// Formatted N-P-K ratio (for example `10-5-5`), or `null` if none recorded.
  String? get npkLabel {
    if (!hasNpk) return null;
    String fmt(double? v) {
      if (v == null) return '0';
      if (v == v.roundToDouble()) return v.round().toString();
      return v.toStringAsFixed(1);
    }

    return '${fmt(nitrogenPct)}-${fmt(phosphorusPct)}-${fmt(potassiumPct)}';
  }

  FertilizerLogRecord copyWith({
    int? id,
    int? plantId,
    DateTime? appliedAt,
    String? productName,
    double? concentrationMlPerL,
    double? volumeMl,
    double? nitrogenPct,
    bool clearNitrogenPct = false,
    double? phosphorusPct,
    bool clearPhosphorusPct = false,
    double? potassiumPct,
    bool clearPotassiumPct = false,
    String? note,
    bool clearNote = false,
  }) {
    return FertilizerLogRecord(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      appliedAt: appliedAt ?? this.appliedAt,
      productName: productName ?? this.productName,
      concentrationMlPerL: concentrationMlPerL ?? this.concentrationMlPerL,
      volumeMl: volumeMl ?? this.volumeMl,
      nitrogenPct: clearNitrogenPct ? null : (nitrogenPct ?? this.nitrogenPct),
      phosphorusPct:
          clearPhosphorusPct ? null : (phosphorusPct ?? this.phosphorusPct),
      potassiumPct:
          clearPotassiumPct ? null : (potassiumPct ?? this.potassiumPct),
      note: clearNote ? null : (note ?? this.note),
    );
  }
}

/// Output snapshot produced by the interactive mix calculator when the user
/// chooses to log a calculated batch.
class FertilizerMixSelection {
  const FertilizerMixSelection({
    required this.waterLiters,
    required this.baseConcentrationMlPerL,
    required this.effectiveConcentrationMlPerL,
    required this.volumeMl,
    required this.doseMl,
    required this.strength,
  });

  final double waterLiters;
  final double baseConcentrationMlPerL;
  final double effectiveConcentrationMlPerL;
  final double volumeMl;
  final double doseMl;
  final FertilizerStrength strength;
}
