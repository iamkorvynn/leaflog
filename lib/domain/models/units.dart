/// Preferred measurement unit system for heights and temperatures.
enum UnitSystem {
  metric,
  imperial;

  String get storageKey => name;

  String get label => this == UnitSystem.metric ? 'Metric' : 'Imperial';

  String get subtitle =>
      this == UnitSystem.metric ? 'Centimetres & °C' : 'Inches & °F';

  String get lengthSuffix => this == UnitSystem.metric ? 'cm' : 'in';

  String get tempSuffix => this == UnitSystem.metric ? '°C' : '°F';

  static UnitSystem fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in UnitSystem.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown unit system: "$raw"');
  }

  static UnitSystem? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}

/// Pure conversion and formatting utilities for measurements.
abstract final class UnitConverter {
  static const double _cmPerInch = 2.54;

  static double cmToInches(double cm) => cm / _cmPerInch;

  static double inchesToCm(double inches) => inches * _cmPerInch;

  static double cToF(double celsius) => (celsius * 9.0 / 5.0) + 32.0;

  static double fToC(double fahrenheit) => (fahrenheit - 32.0) * 5.0 / 9.0;

  static double lengthFromCm(double cm, UnitSystem unit) =>
      unit == UnitSystem.metric ? cm : cmToInches(cm);

  static double lengthToCm(double value, UnitSystem unit) =>
      unit == UnitSystem.metric ? value : inchesToCm(value);

  static double tempFromC(double celsius, UnitSystem unit) =>
      unit == UnitSystem.metric ? celsius : cToF(celsius);

  static double tempToC(double value, UnitSystem unit) =>
      unit == UnitSystem.metric ? value : fToC(value);

  static String formatLength(double cm, UnitSystem unit, {int decimals = 1}) {
    final value = lengthFromCm(cm, unit);
    final formatted = _trimTrailingZero(value, decimals);
    return '$formatted ${unit.lengthSuffix}';
  }

  static String formatLengthDelta(
    double deltaCm,
    UnitSystem unit, {
    int decimals = 1,
  }) {
    final raw = lengthFromCm(deltaCm, unit);
    final value = raw.abs() < 1e-9 ? 0.0 : raw;
    final sign = value > 0 ? '+' : '';
    final formatted = _trimTrailingZero(value, decimals);
    return '$sign$formatted ${unit.lengthSuffix}';
  }

  static String formatTemp(double celsius, UnitSystem unit, {int decimals = 1}) {
    final value = tempFromC(celsius, unit);
    final formatted = _trimTrailingZero(value, decimals);
    return '$formatted${unit.tempSuffix}';
  }

  static String _trimTrailingZero(double value, int decimals) {
    final fixed = value.toStringAsFixed(decimals);
    if (decimals > 0 && fixed.contains('.')) {
      return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
    }
    return fixed;
  }
}
