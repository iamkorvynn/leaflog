/// User-logged local weather conditions used for tracking and watering advice.
enum WeatherCondition {
  sunny,
  cloudy,
  rainy,
  humid,
  dry,
  cold,
  hot,
  windy;

  String get storageKey => name;

  String get label {
    switch (this) {
      case WeatherCondition.sunny:
        return 'Sunny';
      case WeatherCondition.cloudy:
        return 'Cloudy';
      case WeatherCondition.rainy:
        return 'Rainy';
      case WeatherCondition.humid:
        return 'Humid';
      case WeatherCondition.dry:
        return 'Dry';
      case WeatherCondition.cold:
        return 'Cold';
      case WeatherCondition.hot:
        return 'Hot';
      case WeatherCondition.windy:
        return 'Windy';
    }
  }

  static WeatherCondition fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in WeatherCondition.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown weather condition: "$raw"');
  }

  static WeatherCondition? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Immutable domain representation of a manually logged weather observation.
class WeatherEntryRecord {
  const WeatherEntryRecord({
    required this.id,
    required this.recordedAt,
    required this.condition,
    this.tempC,
    this.humidityPct,
    this.rainfallMm,
    this.note,
  });

  final int id;
  final DateTime recordedAt;
  final WeatherCondition condition;
  final double? tempC;
  final int? humidityPct;
  final double? rainfallMm;
  final String? note;

  WeatherEntryRecord copyWith({
    int? id,
    DateTime? recordedAt,
    WeatherCondition? condition,
    double? tempC,
    bool clearTempC = false,
    int? humidityPct,
    bool clearHumidityPct = false,
    double? rainfallMm,
    bool clearRainfallMm = false,
    String? note,
    bool clearNote = false,
  }) {
    return WeatherEntryRecord(
      id: id ?? this.id,
      recordedAt: recordedAt ?? this.recordedAt,
      condition: condition ?? this.condition,
      tempC: clearTempC ? null : (tempC ?? this.tempC),
      humidityPct: clearHumidityPct ? null : (humidityPct ?? this.humidityPct),
      rainfallMm: clearRainfallMm ? null : (rainfallMm ?? this.rainfallMm),
      note: clearNote ? null : (note ?? this.note),
    );
  }
}
