import 'dart:convert';

import '../models/app_preferences.dart';
import '../models/care_action.dart';
import '../models/light_level.dart';
import '../models/plant_records.dart';
import '../models/units.dart';
import 'validators.dart';

/// Current JSON backup format version.
const int kLeafLogBackupSchemaVersion = 1;

/// Settings snapshot included in JSON export/import.
class BackupSettings {
  const BackupSettings({
    required this.themeMode,
    required this.unitSystem,
    required this.notificationsEnabled,
    required this.reminderHour,
    required this.reminderMinute,
    required this.onboardingCompleted,
    this.defaultGreetingName,
  });

  final AppThemeChoice themeMode;
  final UnitSystem unitSystem;
  final bool notificationsEnabled;
  final int reminderHour;
  final int reminderMinute;
  final bool onboardingCompleted;
  final String? defaultGreetingName;
}

/// Complete user data snapshot for JSON export/import.
class LeafLogBackup {
  const LeafLogBackup({
    required this.schemaVersion,
    required this.exportedAt,
    required this.plants,
    required this.schedules,
    required this.logs,
    required this.growthNotes,
    required this.settings,
  });

  final int schemaVersion;
  final DateTime exportedAt;
  final List<PlantRecord> plants;
  final List<CareScheduleRecord> schedules;
  final List<CareLogRecord> logs;
  final List<GrowthNoteRecord> growthNotes;
  final BackupSettings settings;
}

/// Result of parsing and validating an imported JSON backup string.
class BackupValidationResult {
  const BackupValidationResult._({
    this.backup,
    required this.errors,
  });

  factory BackupValidationResult.valid(LeafLogBackup backup) =>
      BackupValidationResult._(backup: backup, errors: const []);

  factory BackupValidationResult.invalid(List<String> errors) =>
      BackupValidationResult._(errors: List.unmodifiable(errors));

  final LeafLogBackup? backup;
  final List<String> errors;

  bool get isValid => backup != null && errors.isEmpty;
}

/// Strict versioned JSON serializer and validator for LeafLog user data.
abstract final class BackupSerializer {
  static String encode(LeafLogBackup backup, {bool pretty = true}) {
    final map = <String, dynamic>{
      'app': 'LeafLog',
      'schemaVersion': backup.schemaVersion,
      'exportedAt': backup.exportedAt.toUtc().toIso8601String(),
      'settings': {
        'themeMode': backup.settings.themeMode.storageKey,
        'unitSystem': backup.settings.unitSystem.storageKey,
        'notificationsEnabled': backup.settings.notificationsEnabled,
        'reminderHour': backup.settings.reminderHour,
        'reminderMinute': backup.settings.reminderMinute,
        'onboardingCompleted': backup.settings.onboardingCompleted,
        'defaultGreetingName': backup.settings.defaultGreetingName,
      },
      'plants': [
        for (final p in backup.plants)
          {
            'id': p.id,
            'name': p.name,
            'species': p.species,
            'room': p.room,
            'lightLevel': p.lightLevel.storageKey,
            'waterIntervalDays': p.waterIntervalDays,
            'fertilizeIntervalDays': p.fertilizeIntervalDays,
            'pruneIntervalDays': p.pruneIntervalDays,
            'mistIntervalDays': p.mistIntervalDays,
            'targetTempC': p.targetTempC,
            'targetHumidityPct': p.targetHumidityPct,
            'photoPath': p.photoPath,
            'notes': p.notes,
            'lastWateredAt': p.lastWateredAt?.toUtc().toIso8601String(),
            'lastFertilizedAt': p.lastFertilizedAt?.toUtc().toIso8601String(),
            'lastPrunedAt': p.lastPrunedAt?.toUtc().toIso8601String(),
            'lastMistedAt': p.lastMistedAt?.toUtc().toIso8601String(),
            'isArchived': p.isArchived,
            'createdAt': p.createdAt.toUtc().toIso8601String(),
            'updatedAt': p.updatedAt.toUtc().toIso8601String(),
          },
      ],
      'schedules': [
        for (final s in backup.schedules)
          {
            'id': s.id,
            'plantId': s.plantId,
            'actionType': s.actionType.storageKey,
            'intervalDays': s.intervalDays,
            'lastCompletedAt': s.lastCompletedAt?.toUtc().toIso8601String(),
            'nextDueAt': s.nextDueAt.toUtc().toIso8601String(),
            'snoozedUntil': s.snoozedUntil?.toUtc().toIso8601String(),
            'isEnabled': s.isEnabled,
          },
      ],
      'logs': [
        for (final l in backup.logs)
          {
            'id': l.id,
            'plantId': l.plantId,
            'actionType': l.actionType.storageKey,
            'performedAt': l.performedAt.toUtc().toIso8601String(),
            'notes': l.notes,
            'wasSkipped': l.wasSkipped,
            'previousDueAt': l.previousDueAt?.toUtc().toIso8601String(),
            'previousLastCompletedAt':
                l.previousLastCompletedAt?.toUtc().toIso8601String(),
          },
      ],
      'growthNotes': [
        for (final n in backup.growthNotes)
          {
            'id': n.id,
            'plantId': n.plantId,
            'recordedAt': n.recordedAt.toUtc().toIso8601String(),
            'heightCm': n.heightCm,
            'leafCount': n.leafCount,
            'note': n.note,
          },
      ],
    };

    if (pretty) {
      return const JsonEncoder.withIndent('  ').convert(map);
    }
    return jsonEncode(map);
  }

  static BackupValidationResult decodeAndValidate(String jsonString) {
    final errors = <String>[];
    if (jsonString.trim().isEmpty) {
      return BackupValidationResult.invalid(['Backup JSON is empty.']);
    }

    dynamic decoded;
    try {
      decoded = jsonDecode(jsonString);
    } on FormatException catch (e) {
      return BackupValidationResult.invalid(['Invalid JSON syntax: ${e.message}']);
    }

    if (decoded is! Map<String, dynamic>) {
      return BackupValidationResult.invalid(['Backup root must be a JSON object.']);
    }

    final appTag = decoded['app'];
    if (appTag != null && appTag != 'LeafLog') {
      errors.add('Unsupported backup source: "$appTag". Expected "LeafLog".');
    }

    final schemaVersion = decoded['schemaVersion'];
    if (schemaVersion is! int) {
      errors.add('Missing or invalid integer "schemaVersion".');
    } else if (schemaVersion < 1 || schemaVersion > kLeafLogBackupSchemaVersion) {
      errors.add(
        'Unsupported schemaVersion $schemaVersion (max supported: $kLeafLogBackupSchemaVersion).',
      );
    }

    final exportedAt = _parseDate(decoded['exportedAt'], 'exportedAt', errors);

    final settingsRaw = decoded['settings'];
    final settings = _parseSettings(settingsRaw, errors);

    final plants = _parsePlants(decoded['plants'], errors);
    final plantIds = plants.map((p) => p.id).toSet();

    final schedules = _parseSchedules(decoded['schedules'], plantIds, errors);
    final logs = _parseLogs(decoded['logs'], plantIds, errors);
    final growthNotes =
        _parseGrowthNotes(decoded['growthNotes'], plantIds, errors);

    if (errors.isNotEmpty || exportedAt == null || settings == null) {
      return BackupValidationResult.invalid(
        errors.isEmpty ? ['Backup validation failed.'] : errors,
      );
    }

    return BackupValidationResult.valid(
      LeafLogBackup(
        schemaVersion: schemaVersion as int,
        exportedAt: exportedAt,
        plants: plants,
        schedules: schedules,
        logs: logs,
        growthNotes: growthNotes,
        settings: settings,
      ),
    );
  }

  static BackupSettings? _parseSettings(dynamic raw, List<String> errors) {
    if (raw is! Map<String, dynamic>) {
      errors.add('Missing or invalid "settings" object.');
      return null;
    }

    final theme = AppThemeChoice.tryParse(_asString(raw['themeMode']));
    if (theme == null) {
      errors.add('Invalid settings.themeMode: "${raw['themeMode']}".');
    }

    final unit = UnitSystem.tryParse(_asString(raw['unitSystem']));
    if (unit == null) {
      errors.add('Invalid settings.unitSystem: "${raw['unitSystem']}".');
    }

    final notif = raw['notificationsEnabled'];
    if (notif is! bool) {
      errors.add('settings.notificationsEnabled must be a boolean.');
    }

    final onboarding = raw['onboardingCompleted'];
    if (onboarding is! bool) {
      errors.add('settings.onboardingCompleted must be a boolean.');
    }

    final hour = raw['reminderHour'];
    final minute = raw['reminderMinute'];
    if (hour is! int || minute is! int) {
      errors.add('settings.reminderHour and reminderMinute must be integers.');
    } else {
      final err = LeafValidators.validateReminderTime(hour, minute);
      if (err != null) errors.add('settings reminder time: $err');
    }

    final greeting = raw['defaultGreetingName'];
    if (greeting != null && greeting is! String) {
      errors.add('settings.defaultGreetingName must be a string or null.');
    }

    if (theme == null ||
        unit == null ||
        notif is! bool ||
        onboarding is! bool ||
        hour is! int ||
        minute is! int) {
      return null;
    }

    return BackupSettings(
      themeMode: theme,
      unitSystem: unit,
      notificationsEnabled: notif,
      reminderHour: hour,
      reminderMinute: minute,
      onboardingCompleted: onboarding,
      defaultGreetingName: greeting is String ? greeting : null,
    );
  }

  static List<PlantRecord> _parsePlants(dynamic raw, List<String> errors) {
    if (raw is! List) {
      errors.add('Missing or invalid "plants" array.');
      return const [];
    }

    final plants = <PlantRecord>[];
    final seenIds = <int>{};

    for (var i = 0; i < raw.length; i++) {
      final item = raw[i];
      final prefix = 'plants[$i]';
      if (item is! Map<String, dynamic>) {
        errors.add('$prefix must be an object.');
        continue;
      }

      final id = item['id'];
      if (id is! int || id <= 0) {
        errors.add('$prefix.id must be a positive integer.');
        continue;
      }
      if (!seenIds.add(id)) {
        errors.add('$prefix.id $id is duplicated.');
        continue;
      }

      final name = _asString(item['name']);
      final nameErr = LeafValidators.validatePlantName(name);
      if (nameErr != null) {
        errors.add('$prefix.name: $nameErr');
      }

      final light = LightLevel.tryParse(_asString(item['lightLevel']));
      if (light == null) {
        errors.add('$prefix.lightLevel is invalid: "${item['lightLevel']}".');
      }

      final waterDays = _asInt(item['waterIntervalDays']);
      final waterErr =
          LeafValidators.validateIntervalDays(waterDays, required: true);
      if (waterErr != null) errors.add('$prefix.waterIntervalDays: $waterErr');

      final fertDays = _asNullableInt(item['fertilizeIntervalDays'], '$prefix.fertilizeIntervalDays', errors);
      final fertErr = LeafValidators.validateIntervalDays(fertDays);
      if (fertErr != null) errors.add('$prefix.fertilizeIntervalDays: $fertErr');

      final pruneDays = _asNullableInt(item['pruneIntervalDays'], '$prefix.pruneIntervalDays', errors);
      final pruneErr = LeafValidators.validateIntervalDays(pruneDays);
      if (pruneErr != null) errors.add('$prefix.pruneIntervalDays: $pruneErr');

      final mistDays = _asNullableInt(item['mistIntervalDays'], '$prefix.mistIntervalDays', errors);
      final mistErr = LeafValidators.validateIntervalDays(mistDays);
      if (mistErr != null) errors.add('$prefix.mistIntervalDays: $mistErr');

      final tempC = _asNullableDouble(item['targetTempC'], '$prefix.targetTempC', errors);
      final tempErr = LeafValidators.validateTargetTempC(tempC);
      if (tempErr != null) errors.add('$prefix.targetTempC: $tempErr');

      final humidity = _asNullableInt(item['targetHumidityPct'], '$prefix.targetHumidityPct', errors);
      final humErr = LeafValidators.validateTargetHumidity(humidity);
      if (humErr != null) errors.add('$prefix.targetHumidityPct: $humErr');

      final archived = item['isArchived'];
      if (archived is! bool) {
        errors.add('$prefix.isArchived must be a boolean.');
      }

      final createdAt = _parseDate(item['createdAt'], '$prefix.createdAt', errors);
      final updatedAt = _parseDate(item['updatedAt'], '$prefix.updatedAt', errors);

      if (name == null ||
          light == null ||
          waterDays == null ||
          archived is! bool ||
          createdAt == null ||
          updatedAt == null) {
        continue;
      }

      plants.add(PlantRecord(
        id: id,
        name: name.trim(),
        species: _asNullableString(item['species']),
        room: _asNullableString(item['room']),
        lightLevel: light,
        waterIntervalDays: waterDays,
        fertilizeIntervalDays: fertDays,
        pruneIntervalDays: pruneDays,
        mistIntervalDays: mistDays,
        targetTempC: tempC,
        targetHumidityPct: humidity,
        photoPath: _asNullableString(item['photoPath']),
        notes: _asNullableString(item['notes']),
        lastWateredAt: _parseOptionalDate(item['lastWateredAt'], '$prefix.lastWateredAt', errors),
        lastFertilizedAt: _parseOptionalDate(item['lastFertilizedAt'], '$prefix.lastFertilizedAt', errors),
        lastPrunedAt: _parseOptionalDate(item['lastPrunedAt'], '$prefix.lastPrunedAt', errors),
        lastMistedAt: _parseOptionalDate(item['lastMistedAt'], '$prefix.lastMistedAt', errors),
        isArchived: archived,
        createdAt: createdAt,
        updatedAt: updatedAt,
      ));
    }

    return plants;
  }

  static List<CareScheduleRecord> _parseSchedules(
    dynamic raw,
    Set<int> validPlantIds,
    List<String> errors,
  ) {
    if (raw is! List) {
      errors.add('Missing or invalid "schedules" array.');
      return const [];
    }

    final schedules = <CareScheduleRecord>[];
    final seenIds = <int>{};
    final seenPairs = <String>{};

    for (var i = 0; i < raw.length; i++) {
      final item = raw[i];
      final prefix = 'schedules[$i]';
      if (item is! Map<String, dynamic>) {
        errors.add('$prefix must be an object.');
        continue;
      }

      final id = item['id'];
      if (id is! int || id <= 0) {
        errors.add('$prefix.id must be a positive integer.');
        continue;
      }
      if (!seenIds.add(id)) {
        errors.add('$prefix.id $id is duplicated.');
        continue;
      }

      final plantId = item['plantId'];
      if (plantId is! int || !validPlantIds.contains(plantId)) {
        errors.add('$prefix.plantId $plantId references a missing plant.');
      }

      final action = CareActionType.tryParse(_asString(item['actionType']));
      if (action == null) {
        errors.add('$prefix.actionType is invalid: "${item['actionType']}".');
      }

      if (plantId is int && action != null) {
        final pairKey = '$plantId:${action.storageKey}';
        if (!seenPairs.add(pairKey)) {
          errors.add('$prefix duplicates schedule for plant $plantId (${action.label}).');
        }
      }

      final interval = _asInt(item['intervalDays']);
      final intervalErr = LeafValidators.validateIntervalDays(interval, required: true);
      if (intervalErr != null) errors.add('$prefix.intervalDays: $intervalErr');

      final nextDue = _parseDate(item['nextDueAt'], '$prefix.nextDueAt', errors);
      final isEnabled = item['isEnabled'];
      if (isEnabled is! bool) {
        errors.add('$prefix.isEnabled must be a boolean.');
      }

      if (plantId is! int ||
          action == null ||
          interval == null ||
          nextDue == null ||
          isEnabled is! bool) {
        continue;
      }

      schedules.add(CareScheduleRecord(
        id: id,
        plantId: plantId,
        actionType: action,
        intervalDays: interval,
        lastCompletedAt: _parseOptionalDate(item['lastCompletedAt'], '$prefix.lastCompletedAt', errors),
        nextDueAt: nextDue,
        snoozedUntil: _parseOptionalDate(item['snoozedUntil'], '$prefix.snoozedUntil', errors),
        isEnabled: isEnabled,
      ));
    }

    return schedules;
  }

  static List<CareLogRecord> _parseLogs(
    dynamic raw,
    Set<int> validPlantIds,
    List<String> errors,
  ) {
    if (raw is! List) {
      errors.add('Missing or invalid "logs" array.');
      return const [];
    }

    final logs = <CareLogRecord>[];
    final seenIds = <int>{};

    for (var i = 0; i < raw.length; i++) {
      final item = raw[i];
      final prefix = 'logs[$i]';
      if (item is! Map<String, dynamic>) {
        errors.add('$prefix must be an object.');
        continue;
      }

      final id = item['id'];
      if (id is! int || id <= 0) {
        errors.add('$prefix.id must be a positive integer.');
        continue;
      }
      if (!seenIds.add(id)) {
        errors.add('$prefix.id $id is duplicated.');
        continue;
      }

      final plantId = item['plantId'];
      if (plantId is! int || !validPlantIds.contains(plantId)) {
        errors.add('$prefix.plantId $plantId references a missing plant.');
      }

      final action = CareActionType.tryParse(_asString(item['actionType']));
      if (action == null) {
        errors.add('$prefix.actionType is invalid: "${item['actionType']}".');
      }

      final performedAt = _parseDate(item['performedAt'], '$prefix.performedAt', errors);
      final wasSkipped = item['wasSkipped'];
      if (wasSkipped is! bool) {
        errors.add('$prefix.wasSkipped must be a boolean.');
      }

      if (plantId is! int ||
          action == null ||
          performedAt == null ||
          wasSkipped is! bool) {
        continue;
      }

      logs.add(CareLogRecord(
        id: id,
        plantId: plantId,
        actionType: action,
        performedAt: performedAt,
        notes: _asNullableString(item['notes']),
        wasSkipped: wasSkipped,
        previousDueAt: _parseOptionalDate(item['previousDueAt'], '$prefix.previousDueAt', errors),
        previousLastCompletedAt: _parseOptionalDate(
          item['previousLastCompletedAt'],
          '$prefix.previousLastCompletedAt',
          errors,
        ),
      ));
    }

    return logs;
  }

  static List<GrowthNoteRecord> _parseGrowthNotes(
    dynamic raw,
    Set<int> validPlantIds,
    List<String> errors,
  ) {
    if (raw is! List) {
      errors.add('Missing or invalid "growthNotes" array.');
      return const [];
    }

    final notes = <GrowthNoteRecord>[];
    final seenIds = <int>{};

    for (var i = 0; i < raw.length; i++) {
      final item = raw[i];
      final prefix = 'growthNotes[$i]';
      if (item is! Map<String, dynamic>) {
        errors.add('$prefix must be an object.');
        continue;
      }

      final id = item['id'];
      if (id is! int || id <= 0) {
        errors.add('$prefix.id must be a positive integer.');
        continue;
      }
      if (!seenIds.add(id)) {
        errors.add('$prefix.id $id is duplicated.');
        continue;
      }

      final plantId = item['plantId'];
      if (plantId is! int || !validPlantIds.contains(plantId)) {
        errors.add('$prefix.plantId $plantId references a missing plant.');
      }

      final recordedAt = _parseDate(item['recordedAt'], '$prefix.recordedAt', errors);
      final heightCm = _asNullableDouble(item['heightCm'], '$prefix.heightCm', errors);
      final leafCount = _asNullableInt(item['leafCount'], '$prefix.leafCount', errors);
      final note = _asNullableString(item['note']);

      final entryErr = LeafValidators.validateGrowthEntry(
        heightCm: heightCm,
        leafCount: leafCount,
        note: note,
      );
      if (entryErr != null) {
        errors.add('$prefix: $entryErr');
      }

      if (plantId is! int || recordedAt == null) continue;

      notes.add(GrowthNoteRecord(
        id: id,
        plantId: plantId,
        recordedAt: recordedAt,
        heightCm: heightCm,
        leafCount: leafCount,
        note: note,
      ));
    }

    return notes;
  }

  static String? _asString(dynamic v) => v is String ? v : null;

  static String? _asNullableString(dynamic v) {
    if (v == null) return null;
    if (v is String) return v;
    return v.toString();
  }

  static int? _asInt(dynamic v) => v is int ? v : null;

  static int? _asNullableInt(dynamic v, String field, List<String> errors) {
    if (v == null) return null;
    if (v is int) return v;
    errors.add('$field must be an integer or null.');
    return null;
  }

  static double? _asNullableDouble(
    dynamic v,
    String field,
    List<String> errors,
  ) {
    if (v == null) return null;
    if (v is num) return v.toDouble();
    errors.add('$field must be a number or null.');
    return null;
  }

  static DateTime? _parseDate(
    dynamic raw,
    String field,
    List<String> errors,
  ) {
    if (raw is! String) {
      errors.add('$field must be an ISO-8601 date string.');
      return null;
    }
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) {
      errors.add('$field is not a valid ISO-8601 date: "$raw".');
    }
    return parsed?.toLocal();
  }

  static DateTime? _parseOptionalDate(
    dynamic raw,
    String field,
    List<String> errors,
  ) {
    if (raw == null) return null;
    return _parseDate(raw, field, errors);
  }
}
