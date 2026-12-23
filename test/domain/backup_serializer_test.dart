import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/backup_serializer.dart';
import 'package:leaflog/domain/models/app_preferences.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';
import 'package:leaflog/domain/models/units.dart';

LeafLogBackup _makeFullBackup() {
  final now = DateTime.utc(2026, 12, 24, 10, 0);
  return LeafLogBackup(
    schemaVersion: kLeafLogBackupSchemaVersion,
    exportedAt: now,
    settings: const BackupSettings(
      themeMode: AppThemeChoice.dark,
      unitSystem: UnitSystem.imperial,
      notificationsEnabled: true,
      reminderHour: 8,
      reminderMinute: 30,
      onboardingCompleted: true,
      defaultGreetingName: 'Ada',
    ),
    plants: [
      PlantRecord(
        id: 1,
        name: 'Fern',
        species: 'Nephrolepis',
        room: 'Bath',
        lightLevel: LightLevel.medium,
        waterIntervalDays: 4,
        fertilizeIntervalDays: 30,
        pruneIntervalDays: 90,
        mistIntervalDays: 2,
        targetTempC: 21.5,
        targetHumidityPct: 65,
        photoPath: '/tmp/fern.jpg',
        notes: 'Mist in the morning',
        lastWateredAt: now.subtract(const Duration(days: 2)),
        isArchived: false,
        createdAt: now.subtract(const Duration(days: 30)),
        updatedAt: now,
      ),
    ],
    schedules: [
      CareScheduleRecord(
        id: 10,
        plantId: 1,
        actionType: CareActionType.water,
        intervalDays: 4,
        lastCompletedAt: now.subtract(const Duration(days: 2)),
        nextDueAt: now.add(const Duration(days: 2)),
        snoozedUntil: null,
        isEnabled: true,
      ),
    ],
    logs: [
      CareLogRecord(
        id: 20,
        plantId: 1,
        actionType: CareActionType.water,
        performedAt: now.subtract(const Duration(days: 2)),
        notes: 'Soaked evenly',
        wasSkipped: false,
        previousDueAt: now.subtract(const Duration(days: 3)),
        previousLastCompletedAt: now.subtract(const Duration(days: 7)),
      ),
    ],
    growthNotes: [
      GrowthNoteRecord(
        id: 30,
        plantId: 1,
        recordedAt: now.subtract(const Duration(days: 1)),
        heightCm: 28.4,
        leafCount: 14,
        note: 'Two new fronds',
      ),
    ],
  );
}

void main() {
  group('BackupSerializer round-trip', () {
    test('empty backup encodes and decodes cleanly', () {
      final empty = LeafLogBackup(
        schemaVersion: 1,
        exportedAt: DateTime.utc(2026, 12, 24),
        plants: const [],
        schedules: const [],
        logs: const [],
        growthNotes: const [],
        settings: const BackupSettings(
          themeMode: AppThemeChoice.system,
          unitSystem: UnitSystem.metric,
          notificationsEnabled: false,
          reminderHour: 9,
          reminderMinute: 0,
          onboardingCompleted: false,
        ),
      );
      final encoded = BackupSerializer.encode(empty);
      final decoded = BackupSerializer.decodeAndValidate(encoded);
      expect(decoded.isValid, isTrue);
      expect(decoded.backup!.plants, isEmpty);
      expect(decoded.backup!.schedules, isEmpty);
      expect(decoded.backup!.logs, isEmpty);
      expect(decoded.backup!.growthNotes, isEmpty);
      expect(decoded.backup!.settings.themeMode, AppThemeChoice.system);
    });

    test('full backup preserves every field through pretty and compact JSON', () {
      final backup = _makeFullBackup();
      for (final pretty in [true, false]) {
        final json = BackupSerializer.encode(backup, pretty: pretty);
        final res = BackupSerializer.decodeAndValidate(json);
        expect(res.isValid, isTrue, reason: res.errors.join(', '));
        final out = res.backup!;
        expect(out.settings.themeMode, AppThemeChoice.dark);
        expect(out.settings.unitSystem, UnitSystem.imperial);
        expect(out.settings.reminderHour, 8);
        expect(out.settings.reminderMinute, 30);
        expect(out.settings.defaultGreetingName, 'Ada');
        expect(out.plants.single.name, 'Fern');
        expect(out.plants.single.targetTempC, 21.5);
        expect(out.plants.single.targetHumidityPct, 65);
        expect(out.schedules.single.actionType, CareActionType.water);
        expect(out.logs.single.previousDueAt, isNotNull);
        expect(out.growthNotes.single.heightCm, 28.4);
        expect(out.growthNotes.single.leafCount, 14);
      }
    });
  });

  group('BackupSerializer validation errors', () {
    Map<String, dynamic> validMap() =>
        jsonDecode(BackupSerializer.encode(_makeFullBackup())) as Map<String, dynamic>;

    test('rejects empty input and bad JSON syntax', () {
      expect(BackupSerializer.decodeAndValidate('   ').isValid, isFalse);
      expect(BackupSerializer.decodeAndValidate('{not json').isValid, isFalse);
      expect(BackupSerializer.decodeAndValidate('[1,2,3]').isValid, isFalse);
    });

    test('rejects wrong app tag and unsupported schemaVersion', () {
      final m1 = validMap()..['app'] = 'OtherApp';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m1)).isValid, isFalse);

      final m2 = validMap()..['schemaVersion'] = 99;
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m2)).isValid, isFalse);

      final m3 = validMap()..['schemaVersion'] = '1';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m3)).isValid, isFalse);
    });

    test('rejects invalid settings fields', () {
      final m = validMap();
      (m['settings'] as Map<String, dynamic>)['themeMode'] = 'rainbow';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m)).isValid, isFalse);

      final m2 = validMap();
      (m2['settings'] as Map<String, dynamic>)['unitSystem'] = 'kelvin';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m2)).isValid, isFalse);

      final m3 = validMap();
      (m3['settings'] as Map<String, dynamic>)['reminderHour'] = 29;
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m3)).isValid, isFalse);

      final m4 = validMap();
      (m4['settings'] as Map<String, dynamic>)['notificationsEnabled'] = 'yes';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m4)).isValid, isFalse);
    });

    test('rejects invalid plant entries and duplicate ids', () {
      final m = validMap();
      final plants = m['plants'] as List<dynamic>;
      final dup = Map<String, dynamic>.from(plants.first as Map<String, dynamic>);
      plants.add(dup);
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m)).isValid, isFalse);

      final m2 = validMap();
      ((m2['plants'] as List).first as Map<String, dynamic>)['name'] = '   ';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m2)).isValid, isFalse);

      final m3 = validMap();
      ((m3['plants'] as List).first as Map<String, dynamic>)['waterIntervalDays'] = 0;
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m3)).isValid, isFalse);

      final m4 = validMap();
      ((m4['plants'] as List).first as Map<String, dynamic>)['lightLevel'] = 'strobe';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m4)).isValid, isFalse);

      final m5 = validMap();
      ((m5['plants'] as List).first as Map<String, dynamic>)['targetHumidityPct'] = 140;
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m5)).isValid, isFalse);
    });

    test('rejects dangling foreign keys in schedules, logs, and growthNotes', () {
      final m1 = validMap();
      ((m1['schedules'] as List).first as Map<String, dynamic>)['plantId'] = 999;
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m1)).isValid, isFalse);

      final m2 = validMap();
      ((m2['logs'] as List).first as Map<String, dynamic>)['plantId'] = 999;
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m2)).isValid, isFalse);

      final m3 = validMap();
      ((m3['growthNotes'] as List).first as Map<String, dynamic>)['plantId'] = 999;
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m3)).isValid, isFalse);
    });

    test('rejects duplicate (plantId, actionType) schedule pairs', () {
      final m = validMap();
      final schedules = m['schedules'] as List<dynamic>;
      final copy = Map<String, dynamic>.from(schedules.first as Map<String, dynamic>)
        ..['id'] = 11;
      schedules.add(copy);
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m)).isValid, isFalse);
    });

    test('rejects invalid growth note with no fields and bad ISO dates', () {
      final m1 = validMap();
      final n = (m1['growthNotes'] as List).first as Map<String, dynamic>;
      n['heightCm'] = null;
      n['leafCount'] = null;
      n['note'] = '  ';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m1)).isValid, isFalse);

      final m2 = validMap()..['exportedAt'] = 'not-a-date';
      expect(BackupSerializer.decodeAndValidate(jsonEncode(m2)).isValid, isFalse);
    });
  });
}
