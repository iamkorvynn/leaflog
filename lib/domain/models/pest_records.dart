/// Severity tier for a recorded pest or disease incident.
enum PestSeverity {
  low,
  moderate,
  high,
  critical;

  String get storageKey => name;

  String get label {
    switch (this) {
      case PestSeverity.low:
        return 'Low';
      case PestSeverity.moderate:
        return 'Moderate';
      case PestSeverity.high:
        return 'High';
      case PestSeverity.critical:
        return 'Critical';
    }
  }

  /// Numeric priority rank where larger values indicate greater urgency.
  int get priorityRank {
    switch (this) {
      case PestSeverity.low:
        return 1;
      case PestSeverity.moderate:
        return 2;
      case PestSeverity.high:
        return 3;
      case PestSeverity.critical:
        return 4;
    }
  }

  /// Default treatment cadence in calendar days for this severity level.
  int get defaultTreatmentIntervalDays {
    switch (this) {
      case PestSeverity.low:
        return 7;
      case PestSeverity.moderate:
        return 5;
      case PestSeverity.high:
        return 3;
      case PestSeverity.critical:
        return 2;
    }
  }

  static PestSeverity fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in PestSeverity.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown pest severity: "$raw"');
  }

  static PestSeverity? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Lifecycle status for a recorded pest or disease incident.
enum PestStatus {
  active,
  treating,
  monitoring,
  resolved;

  String get storageKey => name;

  String get label {
    switch (this) {
      case PestStatus.active:
        return 'Active';
      case PestStatus.treating:
        return 'Treating';
      case PestStatus.monitoring:
        return 'Monitoring';
      case PestStatus.resolved:
        return 'Resolved';
    }
  }

  bool get isResolved => this == PestStatus.resolved;

  bool get isOpen => this != PestStatus.resolved;

  static PestStatus fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in PestStatus.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown pest status: "$raw"');
  }

  static PestStatus? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Immutable domain record for a pest or disease incident on a plant.
class PestIncidentRecord {
  const PestIncidentRecord({
    required this.id,
    required this.plantId,
    required this.detectedAt,
    required this.pestName,
    required this.severity,
    required this.status,
    this.note,
    this.resolvedAt,
  });

  final int id;
  final int plantId;
  final DateTime detectedAt;
  final String pestName;
  final PestSeverity severity;
  final PestStatus status;
  final String? note;
  final DateTime? resolvedAt;

  PestIncidentRecord copyWith({
    int? id,
    int? plantId,
    DateTime? detectedAt,
    String? pestName,
    PestSeverity? severity,
    PestStatus? status,
    String? note,
    bool clearNote = false,
    DateTime? resolvedAt,
    bool clearResolvedAt = false,
  }) {
    return PestIncidentRecord(
      id: id ?? this.id,
      plantId: plantId ?? this.plantId,
      detectedAt: detectedAt ?? this.detectedAt,
      pestName: pestName ?? this.pestName,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      note: clearNote ? null : (note ?? this.note),
      resolvedAt: clearResolvedAt ? null : (resolvedAt ?? this.resolvedAt),
    );
  }
}

/// Immutable domain record for a treatment applied to a pest incident.
class PestTreatmentRecord {
  const PestTreatmentRecord({
    required this.id,
    required this.incidentId,
    required this.treatedAt,
    required this.treatment,
    this.note,
  });

  final int id;
  final int incidentId;
  final DateTime treatedAt;
  final String treatment;
  final String? note;

  PestTreatmentRecord copyWith({
    int? id,
    int? incidentId,
    DateTime? treatedAt,
    String? treatment,
    String? note,
    bool clearNote = false,
  }) {
    return PestTreatmentRecord(
      id: id ?? this.id,
      incidentId: incidentId ?? this.incidentId,
      treatedAt: treatedAt ?? this.treatedAt,
      treatment: treatment ?? this.treatment,
      note: clearNote ? null : (note ?? this.note),
    );
  }
}
