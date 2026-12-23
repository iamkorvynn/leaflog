import 'care_action.dart';

/// Meteorological seasons used for seasonal care guidance and interval pacing.
enum Season {
  spring,
  summer,
  autumn,
  winter;

  String get storageKey => name;

  String get label {
    switch (this) {
      case Season.spring:
        return 'Spring';
      case Season.summer:
        return 'Summer';
      case Season.autumn:
        return 'Autumn';
      case Season.winter:
        return 'Winter';
    }
  }

  String get description {
    switch (this) {
      case Season.spring:
        return 'Longer days awaken active growth. Gradually resume regular feeding and consider repotting root-bound plants.';
      case Season.summer:
        return 'Warm temperatures and bright light speed up evaporation. Check soil moisture more often and shield tender leaves from harsh midday sun.';
      case Season.autumn:
        return 'Light begins to soften and growth slows down. Taper fertilizing and ease back on watering as potting mix dries more slowly.';
      case Season.winter:
        return 'Shorter days trigger rest or dormancy for most plants. Water sparingly, pause heavy feeding, and watch for dry indoor heating air.';
    }
  }

  /// Practical, concise care priorities for this season.
  List<String> get careFocus {
    switch (this) {
      case Season.spring:
        return const [
          'Resume light fertilizing as new shoots appear',
          'Repot root-bound plants into slightly larger containers',
          'Rotate pots regularly for balanced growth toward the sun',
          'Prune leggy or spent stems to encourage fuller branching',
        ];
      case Season.summer:
        return const [
          'Check soil moisture more frequently during warm spells',
          'Filter harsh midday light to prevent leaf scorch',
          'Boost humidity or mist moisture-loving foliage',
          'Keep steady feeding for actively growing plants',
        ];
      case Season.autumn:
        return const [
          'Stretch watering intervals as evaporation slows',
          'Taper fertilizing before plants enter winter rest',
          'Move tender plants away from cool drafts and windows',
          'Tidy yellowing leaves and dust foliage for winter light',
        ];
      case Season.winter:
        return const [
          'Allow soil to dry more deeply between waterings',
          'Pause or halve fertilizer during slower growth',
          'Keep foliage away from cold panes and heating vents',
          'Group plants together to buffer dry indoor air',
        ];
    }
  }

  static Season fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in Season.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown season: "$raw"');
  }

  static Season? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Earth hemisphere controlling which months correspond to each season.
enum Hemisphere {
  northern,
  southern;

  String get storageKey => name;

  String get label {
    switch (this) {
      case Hemisphere.northern:
        return 'Northern';
      case Hemisphere.southern:
        return 'Southern';
    }
  }

  static Hemisphere fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in Hemisphere.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown hemisphere: "$raw"');
  }

  static Hemisphere? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Immutable projection of an upcoming care task paired with its season.
class SeasonalTask {
  const SeasonalTask({
    required this.plantId,
    required this.plantName,
    required this.action,
    required this.dueDate,
    required this.season,
  });

  final int plantId;
  final String plantName;
  final CareActionType action;
  final DateTime dueDate;
  final Season season;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SeasonalTask &&
        other.plantId == plantId &&
        other.plantName == plantName &&
        other.action == action &&
        other.dueDate == dueDate &&
        other.season == season;
  }

  @override
  int get hashCode => Object.hash(plantId, plantName, action, dueDate, season);

  @override
  String toString() =>
      'SeasonalTask(plantId: $plantId, plantName: $plantName, action: ${action.storageKey}, dueDate: $dueDate, season: ${season.storageKey})';
}
