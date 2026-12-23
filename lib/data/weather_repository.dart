import 'package:drift/drift.dart';

import '../domain/logic/date_utils.dart';
import '../domain/models/weather_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for manually logged weather observations.
extension WeatherRepositoryExtension on LeafLogRepository {
  /// Watches all logged weather entries ordered newest-first.
  Stream<List<WeatherEntryRecord>> watchWeatherEntries() {
    final query = db.select(db.weatherEntries)
      ..orderBy([
        (t) => OrderingTerm.desc(t.recordedAt),
        (t) => OrderingTerm.desc(t.id),
      ]);
    return query.watch().map((rows) => rows.map(_mapWeatherEntry).toList());
  }

  /// Inserts a new manual weather entry and returns its row ID.
  Future<int> addWeatherEntry({
    DateTime? recordedAt,
    required WeatherCondition condition,
    double? tempC,
    int? humidityPct,
    double? rainfallMm,
    String? note,
  }) {
    return db.into(db.weatherEntries).insert(
          WeatherEntriesCompanion.insert(
            recordedAt: recordedAt ?? repositoryNow(),
            condition: condition.storageKey,
            tempC: Value(tempC),
            humidityPct: Value(humidityPct),
            rainfallMm: Value(rainfallMm),
            note: Value(nullIfBlank(note)),
          ),
        );
  }

  /// Deletes a single weather entry by [entryId].
  Future<void> deleteWeatherEntry(int entryId) {
    return (db.delete(db.weatherEntries)..where((t) => t.id.equals(entryId)))
        .go();
  }

  /// Fetches non-future weather entries recorded within the last [days] days,
  /// ordered newest-first.
  Future<List<WeatherEntryRecord>> recentWeatherEntries(int days) async {
    if (days < 0) return const [];
    final today = LeafDateUtils.startOfDay(repositoryNow());
    final cutoff = LeafDateUtils.addDays(today, -days);
    final tomorrow = LeafDateUtils.addDays(today, 1);

    final rows = await (db.select(db.weatherEntries)
          ..where(
            (t) =>
                t.recordedAt.isBiggerOrEqualValue(cutoff) &
                t.recordedAt.isSmallerThanValue(tomorrow),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.recordedAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
    return rows.map(_mapWeatherEntry).toList();
  }
}

WeatherEntryRecord _mapWeatherEntry(WeatherEntry row) => WeatherEntryRecord(
      id: row.id,
      recordedAt: row.recordedAt,
      condition:
          WeatherCondition.tryParse(row.condition) ?? WeatherCondition.cloudy,
      tempC: row.tempC,
      humidityPct: row.humidityPct,
      rainfallMm: row.rainfallMm,
      note: row.note,
    );
