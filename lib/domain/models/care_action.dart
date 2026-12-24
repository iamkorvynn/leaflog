/// Supported plant care action types.
enum CareActionType {
  water,
  fertilize,
  mist,
  prune,
  repot;

  String get storageKey => name;

  String get label {
    switch (this) {
      case CareActionType.water:
        return 'Water';
      case CareActionType.fertilize:
        return 'Fertilize';
      case CareActionType.mist:
        return 'Mist';
      case CareActionType.prune:
        return 'Prune';
      case CareActionType.repot:
        return 'Repot';
    }
  }

  String get pastTense {
    switch (this) {
      case CareActionType.water:
        return 'Watered';
      case CareActionType.fertilize:
        return 'Fertilized';
      case CareActionType.mist:
        return 'Misted';
      case CareActionType.prune:
        return 'Pruned';
      case CareActionType.repot:
        return 'Repotted';
    }
  }

  String get groupHeading {
    switch (this) {
      case CareActionType.water:
        return 'Water';
      case CareActionType.fertilize:
        return 'Feed';
      case CareActionType.mist:
        return 'Mist';
      case CareActionType.prune:
        return 'Prune';
      case CareActionType.repot:
        return 'Repot';
    }
  }

  /// Typical default interval in days when a user enables this action.
  int get defaultIntervalDays {
    switch (this) {
      case CareActionType.water:
        return 7;
      case CareActionType.fertilize:
        return 30;
      case CareActionType.mist:
        return 3;
      case CareActionType.prune:
        return 90;
      case CareActionType.repot:
        return 365;
    }
  }

  /// Display sort order for checklists and detail screens.
  int get sortOrder {
    switch (this) {
      case CareActionType.water:
        return 0;
      case CareActionType.mist:
        return 1;
      case CareActionType.fertilize:
        return 2;
      case CareActionType.prune:
        return 3;
      case CareActionType.repot:
        return 4;
    }
  }

  static CareActionType fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in CareActionType.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown care action type: "$raw"');
  }

  static CareActionType? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}
