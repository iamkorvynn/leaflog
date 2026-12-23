/// How a plant's logged light exposure compares to its target range.
enum LightAdequacy {
  tooLow,
  adequate,
  tooHigh,
  unknown;

  /// Persisted storage key for this adequacy classification.
  String get storageKey {
    switch (this) {
      case LightAdequacy.tooLow:
        return 'too_low';
      case LightAdequacy.adequate:
        return 'adequate';
      case LightAdequacy.tooHigh:
        return 'too_high';
      case LightAdequacy.unknown:
        return 'unknown';
    }
  }

  /// Human-readable short label for chips and summaries.
  String get label {
    switch (this) {
      case LightAdequacy.tooLow:
        return 'Too low';
      case LightAdequacy.adequate:
        return 'Adequate';
      case LightAdequacy.tooHigh:
        return 'Too high';
      case LightAdequacy.unknown:
        return 'Unknown';
    }
  }

  /// Concise description explaining the adequacy state.
  String get description {
    switch (this) {
      case LightAdequacy.tooLow:
        return 'Below this plant’s daily target light hours.';
      case LightAdequacy.adequate:
        return 'Within this plant’s ideal daily light window.';
      case LightAdequacy.tooHigh:
        return 'Above this plant’s daily target light hours.';
      case LightAdequacy.unknown:
        return 'Not enough valid exposure data to evaluate.';
    }
  }

  static LightAdequacy fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    switch (normalized) {
      case 'too_low':
      case 'toolow':
        return LightAdequacy.tooLow;
      case 'adequate':
        return LightAdequacy.adequate;
      case 'too_high':
      case 'toohigh':
        return LightAdequacy.tooHigh;
      case 'unknown':
        return LightAdequacy.unknown;
      default:
        throw FormatException('Unknown light adequacy: "$raw"');
    }
  }

  static LightAdequacy? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Immutable domain representation of a logged light exposure entry.
class LightLogRecord {
  const LightLogRecord({
    required this.id,
    required this.plantId,
    required this.recordedAt,
    required this.hoursOfLight,
    this.intensityLux,
    this.location,
    this.note,
  });

  final int id;
  final int plantId;
  final DateTime recordedAt;
  final double hoursOfLight;
  final int? intensityLux;
  final String? location;
  final String? note;

  LightLogRecord copyWith({
    int? id,
    int? plantId,
    DateTime? recordedAt,
    double? hoursOfLight,
    int? intensityLux,
    bool clearIntensityLux = false,
    String? location,
    bool clearLocation = false,
    String? note,
    bool clearNote = false,
  }) {
    return LightLogRecord(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      recordedAt: recordedAt ?? this.recordedAt,
      hoursOfLight: hoursOfLight ?? this.hoursOfLight,
      intensityLux:
          clearIntensityLux ? null : (intensityLux ?? this.intensityLux),
      location: clearLocation ? null : (location ?? this.location),
      note: clearNote ? null : (note ?? this.note),
    );
  }
}
