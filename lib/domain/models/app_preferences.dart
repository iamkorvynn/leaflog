/// Theme preference stored in local settings.
enum AppThemeChoice {
  system,
  light,
  dark;

  String get storageKey => name;

  String get label {
    switch (this) {
      case AppThemeChoice.system:
        return 'System';
      case AppThemeChoice.light:
        return 'Light';
      case AppThemeChoice.dark:
        return 'Dark';
    }
  }

  static AppThemeChoice fromStorageKey(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final value in AppThemeChoice.values) {
      if (value.name.toLowerCase() == normalized) {
        return value;
      }
    }
    throw FormatException('Unknown theme choice: "$raw"');
  }

  static AppThemeChoice? tryParse(String? raw) {
    if (raw == null) return null;
    try {
      return fromStorageKey(raw);
    } on FormatException {
      return null;
    }
  }
}
