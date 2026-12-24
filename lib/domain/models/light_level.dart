/// Ambient light requirements for a plant.
enum LightLevel {
  low,
  medium,
  brightIndirect,
  direct;

  String get storageKey => name;

  String get label {
    switch (this) {
      case LightLevel.low:
        return 'Low';
      case LightLevel.medium:
        return 'Medium';
      case LightLevel.brightIndirect:
        return 'Bright indirect';
      case LightLevel.direct:
        return 'Direct sun';
    }
  }

  String get shortLabel {
    switch (this) {
      case LightLevel.low:
        return 'Low';
      case LightLevel.medium:
        return 'Medium';
      case LightLevel.brightIndirect:
        return 'Bright';
      case LightLevel.direct:
        return 'Direct';
    }
  }

  String get description {
    switch (this) {
      case LightLevel.low:
        return 'Shaded corner or north-facing spot with minimal direct sun.';
      case LightLevel.medium:
        return 'Soft daylight a few feet from an unobstructed window.';
      case LightLevel.brightIndirect:
        return 'Bright room near a window, shielded from harsh midday rays.';
      case LightLevel.direct:
        return 'Several hours of direct sunbeams each day.';
    }
  }

  static LightLevel fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in LightLevel.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown light level: "$raw"');
  }

  static LightLevel? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}
