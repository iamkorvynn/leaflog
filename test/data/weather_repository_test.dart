import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/weather_repository.dart';
import 'package:leaflog/domain/models/weather_records.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  late DateTime currentTime;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    currentTime = DateTime(2026, 12, 24, 9, 0);
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => currentTime);
  });

  tearDown(() async {
    await db.close();
  });

  test('starts empty with no weather entries', () async {
    expect(await repo.watchWeatherEntries().first, isEmpty);
    expect(await repo.recentWeatherEntries(7), isEmpty);
  });

  test('addWeatherEntry uses clock default, trims blank notes, and preserves fields', () async {
    final firstId = await repo.addWeatherEntry(
      condition: WeatherCondition.rainy,
      tempC: 16.5,
      humidityPct: 82,
      rainfallMm: 7.4,
      note: '   ',
    );
    final secondId = await repo.addWeatherEntry(
      recordedAt: DateTime(2026, 12, 22),
      condition: WeatherCondition.sunny,
      tempC: 24.0,
      note: '  Bright morning  ',
    );

    final entries = await repo.watchWeatherEntries().first;
    expect(entries.length, 2);

    final newest = entries.first;
    expect(newest.id, firstId);
    expect(newest.condition, WeatherCondition.rainy);
    expect(newest.tempC, 16.5);
    expect(newest.humidityPct, 82);
    expect(newest.rainfallMm, 7.4);
    expect(newest.note, isNull);
    expect(newest.recordedAt, currentTime);

    final older = entries.last;
    expect(older.id, secondId);
    expect(older.condition, WeatherCondition.sunny);
    expect(older.note, 'Bright morning');
  });

  test('recentWeatherEntries filters by day cutoff and excludes future entries', () async {
    await repo.addWeatherEntry(
      recordedAt: DateTime(2026, 12, 25, 10, 0),
      condition: WeatherCondition.hot,
    );
    await repo.addWeatherEntry(
      recordedAt: DateTime(2026, 12, 24, 15, 0),
      condition: WeatherCondition.cloudy,
    );
    await repo.addWeatherEntry(
      recordedAt: DateTime(2026, 12, 22, 0, 0),
      condition: WeatherCondition.rainy,
      rainfallMm: 6,
    );
    await repo.addWeatherEntry(
      recordedAt: DateTime(2026, 12, 21, 23, 59),
      condition: WeatherCondition.dry,
    );

    final lastTwo = await repo.recentWeatherEntries(2);
    expect(
      lastTwo.map((e) => e.condition).toList(),
      [WeatherCondition.cloudy, WeatherCondition.rainy],
    );

    final lastThree = await repo.recentWeatherEntries(3);
    expect(
      lastThree.map((e) => e.condition).toList(),
      [
        WeatherCondition.cloudy,
        WeatherCondition.rainy,
        WeatherCondition.dry,
      ],
    );

    expect(await repo.recentWeatherEntries(-1), isEmpty);
  });

  test('deleteWeatherEntry removes targeted row and emits update', () async {
    final firstId = await repo.addWeatherEntry(
      recordedAt: DateTime(2026, 12, 20),
      condition: WeatherCondition.windy,
    );
    await repo.addWeatherEntry(
      recordedAt: DateTime(2026, 12, 23),
      condition: WeatherCondition.humid,
    );

    await repo.deleteWeatherEntry(firstId);
    final remaining = await repo.watchWeatherEntries().first;
    expect(remaining.length, 1);
    expect(remaining.first.condition, WeatherCondition.humid);
  });
}
