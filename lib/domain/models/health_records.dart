/// Qualitative band for a plant health score on a 0–100 scale.
enum HealthGrade {
  thriving,
  healthy,
  watch,
  struggling,
  critical;

  String get storageKey => name;

  String get label {
    switch (this) {
      case HealthGrade.thriving:
        return 'Thriving';
      case HealthGrade.healthy:
        return 'Healthy';
      case HealthGrade.watch:
        return 'Watch';
      case HealthGrade.struggling:
        return 'Struggling';
      case HealthGrade.critical:
        return 'Critical';
    }
  }

  String get description {
    switch (this) {
      case HealthGrade.thriving:
        return 'Strong vigour and consistent care';
      case HealthGrade.healthy:
        return 'Doing well with minor room to grow';
      case HealthGrade.watch:
        return 'Keep an eye on watering and light';
      case HealthGrade.struggling:
        return 'Showing signs of stress — check conditions';
      case HealthGrade.critical:
        return 'Needs immediate attention and recovery care';
    }
  }

  /// Inclusive lower bound percentage (0–100) for this grade.
  int get minScore {
    switch (this) {
      case HealthGrade.thriving:
        return 85;
      case HealthGrade.healthy:
        return 70;
      case HealthGrade.watch:
        return 50;
      case HealthGrade.struggling:
        return 30;
      case HealthGrade.critical:
        return 0;
    }
  }

  static HealthGrade fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in HealthGrade.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown health grade: "$raw"');
  }

  static HealthGrade? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Immutable domain representation of a dated plant health score snapshot.
class HealthSnapshotRecord {
  const HealthSnapshotRecord({
    required this.id,
    required this.plantId,
    required this.recordedAt,
    required this.scorePercent,
    this.note,
  });

  final int id;
  final int plantId;
  final DateTime recordedAt;
  final int scorePercent;
  final String? note;

  HealthSnapshotRecord copyWith({
    int? id,
    int? plantId,
    DateTime? recordedAt,
    int? scorePercent,
    String? note,
    bool clearNote = false,
  }) {
    return HealthSnapshotRecord(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      recordedAt: recordedAt ?? this.recordedAt,
      scorePercent: scorePercent ?? this.scorePercent,
      note: clearNote ? null : (note ?? this.note),
    );
  }
}
