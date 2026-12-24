/// Form and domain validation helpers returning user-friendly error strings.
abstract final class LeafValidators {
  static const int maxNameLength = 80;
  static const int maxSpeciesLength = 100;
  static const int maxRoomLength = 60;
  static const int maxNotesLength = 1000;
  static const int minIntervalDays = 1;
  static const int maxIntervalDays = 730;
  static const double minTempC = -10.0;
  static const double maxTempC = 55.0;
  static const int minHumidityPct = 0;
  static const int maxHumidityPct = 100;
  static const double minHeightCm = 0.1;
  static const double maxHeightCm = 2000.0;
  static const int minLeafCount = 0;
  static const int maxLeafCount = 10000;

  static String? validatePlantName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Give your plant a name.';
    }
    if (trimmed.length > maxNameLength) {
      return 'Name must be $maxNameLength characters or fewer.';
    }
    return null;
  }

  static String? validateSpecies(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length > maxSpeciesLength) {
      return 'Species must be $maxSpeciesLength characters or fewer.';
    }
    return null;
  }

  static String? validateRoom(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length > maxRoomLength) {
      return 'Room must be $maxRoomLength characters or fewer.';
    }
    return null;
  }

  static String? validateNotes(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length > maxNotesLength) {
      return 'Notes must be $maxNotesLength characters or fewer.';
    }
    return null;
  }

  static String? validateIntervalDays(int? value, {bool required = false}) {
    if (value == null) {
      return required ? 'Enter an interval in days.' : null;
    }
    if (value < minIntervalDays) {
      return 'Interval must be at least $minIntervalDays day.';
    }
    if (value > maxIntervalDays) {
      return 'Interval cannot exceed $maxIntervalDays days.';
    }
    return null;
  }

  static String? validateTargetTempC(double? value) {
    if (value == null) return null;
    if (value.isNaN || value.isInfinite) {
      return 'Enter a valid temperature.';
    }
    if (value < minTempC || value > maxTempC) {
      return 'Temperature should be between -10°C and 55°C.';
    }
    return null;
  }

  static String? validateTargetHumidity(int? value) {
    if (value == null) return null;
    if (value < minHumidityPct || value > maxHumidityPct) {
      return 'Humidity must be between 0% and 100%.';
    }
    return null;
  }

  static String? validateGrowthEntry({
    double? heightCm,
    int? leafCount,
    String? note,
  }) {
    final trimmedNote = note?.trim() ?? '';
    if (heightCm == null && leafCount == null && trimmedNote.isEmpty) {
      return 'Add a height, leaf count, or note.';
    }
    if (heightCm != null) {
      if (heightCm.isNaN || heightCm.isInfinite) {
        return 'Enter a valid height.';
      }
      if (heightCm < minHeightCm || heightCm > maxHeightCm) {
        return 'Height must be between $minHeightCm and $maxHeightCm cm.';
      }
    }
    if (leafCount != null) {
      if (leafCount < minLeafCount || leafCount > maxLeafCount) {
        return 'Leaf count must be between $minLeafCount and $maxLeafCount.';
      }
    }
    if (trimmedNote.length > maxNotesLength) {
      return 'Note must be $maxNotesLength characters or fewer.';
    }
    return null;
  }

  static String? validateReminderTime(int hour, int minute) {
    if (hour < 0 || hour > 23) return 'Hour must be between 0 and 23.';
    if (minute < 0 || minute > 59) return 'Minute must be between 0 and 59.';
    return null;
  }
}
