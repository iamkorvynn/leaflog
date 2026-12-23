/// Propagation technique used to grow a new plant.
enum PropagationMethod {
  water,
  soil,
  division,
  leafCutting,
  stemCutting,
  airLayering;

  String get storageKey => name;

  String get label {
    switch (this) {
      case PropagationMethod.water:
        return 'Water';
      case PropagationMethod.soil:
        return 'Soil';
      case PropagationMethod.division:
        return 'Division';
      case PropagationMethod.leafCutting:
        return 'Leaf cutting';
      case PropagationMethod.stemCutting:
        return 'Stem cutting';
      case PropagationMethod.airLayering:
        return 'Air layering';
    }
  }

  /// Typical calendar days expected before visible roots establish.
  int get expectedRootingDays {
    switch (this) {
      case PropagationMethod.water:
        return 14;
      case PropagationMethod.soil:
        return 21;
      case PropagationMethod.division:
        return 7;
      case PropagationMethod.leafCutting:
        return 28;
      case PropagationMethod.stemCutting:
        return 18;
      case PropagationMethod.airLayering:
        return 42;
    }
  }

  static PropagationMethod fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in PropagationMethod.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown propagation method: "$raw"');
  }

  static PropagationMethod? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Lifecycle stage of a propagation attempt.
enum PropagationStatus {
  started,
  rooting,
  rooted,
  potted,
  failed;

  String get storageKey => name;

  String get label {
    switch (this) {
      case PropagationStatus.started:
        return 'Started';
      case PropagationStatus.rooting:
        return 'Rooting';
      case PropagationStatus.rooted:
        return 'Rooted';
      case PropagationStatus.potted:
        return 'Potted';
      case PropagationStatus.failed:
        return 'Failed';
    }
  }

  /// Whether the propagation is still waiting to develop roots.
  bool get isActive =>
      this == PropagationStatus.started || this == PropagationStatus.rooting;

  /// Whether the propagation developed roots successfully.
  bool get isSuccessful =>
      this == PropagationStatus.rooted || this == PropagationStatus.potted;

  /// Whether the lifecycle has reached a final state.
  bool get isTerminal =>
      this == PropagationStatus.potted || this == PropagationStatus.failed;

  /// Returns the next sequential lifecycle step, or `null` when terminal.
  PropagationStatus? get nextStep {
    switch (this) {
      case PropagationStatus.started:
        return PropagationStatus.rooting;
      case PropagationStatus.rooting:
        return PropagationStatus.rooted;
      case PropagationStatus.rooted:
        return PropagationStatus.potted;
      case PropagationStatus.potted:
      case PropagationStatus.failed:
        return null;
    }
  }

  static PropagationStatus fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in PropagationStatus.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown propagation status: "$raw"');
  }

  static PropagationStatus? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Immutable domain record for a tracked plant propagation.
class PropagationRecord {
  const PropagationRecord({
    required this.id,
    this.parentPlantId,
    required this.method,
    required this.startedAt,
    required this.status,
    this.rootedAt,
    this.pottedAt,
    this.note,
  });

  final int id;
  final int? parentPlantId;
  final PropagationMethod method;
  final DateTime startedAt;
  final PropagationStatus status;
  final DateTime? rootedAt;
  final DateTime? pottedAt;
  final String? note;

  PropagationRecord copyWith({
    int? id,
    int? parentPlantId,
    bool clearParentPlantId = false,
    PropagationMethod? method,
    DateTime? startedAt,
    PropagationStatus? status,
    DateTime? rootedAt,
    bool clearRootedAt = false,
    DateTime? pottedAt,
    bool clearPottedAt = false,
    String? note,
    bool clearNote = false,
  }) {
    return PropagationRecord(
      id: id ?? this.id,
      parentPlantId:
          clearParentPlantId ? null : (parentPlantId ?? this.parentPlantId),
      method: method ?? this.method,
      startedAt: startedAt ?? this.startedAt,
      status: status ?? this.status,
      rootedAt: clearRootedAt ? null : (rootedAt ?? this.rootedAt),
      pottedAt: clearPottedAt ? null : (pottedAt ?? this.pottedAt),
      note: clearNote ? null : (note ?? this.note),
    );
  }
}
