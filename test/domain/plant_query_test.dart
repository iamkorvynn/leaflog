import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/plant_query.dart';
import 'package:leaflog/domain/models/due_status.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/plant_records.dart';

PlantWithSummary _item({
  required int id,
  required String name,
  String? species,
  String? room,
  LightLevel light = LightLevel.brightIndirect,
  DueStatus status = DueStatus.upcoming,
  DateTime? nextWaterDue,
  DateTime? lastWateredAt,
  DateTime? createdAt,
  String? notes,
  bool archived = false,
}) {
  final created = createdAt ?? DateTime(2026, 12, 1 + id);
  return PlantWithSummary(
    plant: PlantRecord(
      id: id,
      name: name,
      species: species,
      room: room,
      lightLevel: light,
      waterIntervalDays: 7,
      lastWateredAt: lastWateredAt,
      notes: notes,
      isArchived: archived,
      createdAt: created,
      updatedAt: created,
    ),
    schedules: const [],
    primaryStatus: status,
    nextWaterDue: nextWaterDue,
    healthScore: 1.0,
    overdueCount: status == DueStatus.overdue ? 1 : 0,
    dueTodayCount: status == DueStatus.dueToday ? 1 : 0,
  );
}

void main() {
  final items = [
    _item(
      id: 1,
      name: 'Boston Fern',
      species: 'Nephrolepis exaltata',
      room: 'Living room',
      light: LightLevel.medium,
      status: DueStatus.overdue,
      nextWaterDue: DateTime(2026, 12, 22),
      lastWateredAt: DateTime(2026, 12, 15),
      notes: 'Likes humidity',
    ),
    _item(
      id: 2,
      name: 'Aloe',
      species: 'Aloe vera',
      room: 'Kitchen',
      light: LightLevel.direct,
      status: DueStatus.upcoming,
      nextWaterDue: DateTime(2026, 12, 30),
      lastWateredAt: DateTime(2026, 12, 23),
    ),
    _item(
      id: 3,
      name: 'Snake Plant',
      species: 'Dracaena trifasciata',
      room: 'Bedroom',
      light: LightLevel.low,
      status: DueStatus.dueToday,
      nextWaterDue: DateTime(2026, 12, 24),
    ),
    _item(
      id: 4,
      name: 'Old Herb',
      room: 'Kitchen',
      archived: true,
      status: DueStatus.upcoming,
    ),
  ];

  group('PlantQueryEngine filtering', () {
    test('excludes archived plants by default', () {
      final result = PlantQueryEngine.apply(items, const PlantFilter());
      expect(result.length, 3);
      expect(result.any((p) => p.plant.name == 'Old Herb'), isFalse);
    });

    test('includes archived plants when requested', () {
      final result = PlantQueryEngine.apply(
        items,
        const PlantFilter(includeArchived: true),
      );
      expect(result.length, 4);
    });

    test('searches across name, species, room, and notes case-insensitively', () {
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(searchQuery: '  fern ')).single.plant.id,
        1,
      );
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(searchQuery: 'trifasciata')).single.plant.id,
        3,
      );
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(searchQuery: 'kitchen')).single.plant.id,
        2,
      );
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(searchQuery: 'humidity')).single.plant.id,
        1,
      );
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(searchQuery: 'zzz')),
        isEmpty,
      );
    });

    test('filters by room, light level, and due status', () {
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(room: 'Bedroom')).single.plant.id,
        3,
      );
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(lightLevel: LightLevel.direct)).single.plant.id,
        2,
      );
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(dueStatus: DueStatus.overdue)).single.plant.id,
        1,
      );
    });

    test('combines multiple filters cleanly', () {
      final result = PlantQueryEngine.apply(
        items,
        const PlantFilter(room: 'Living room', lightLevel: LightLevel.low),
      );
      expect(result, isEmpty);
    });

    test('hasActiveFilters detects every active filter flag', () {
      expect(const PlantFilter().hasActiveFilters, isFalse);
      expect(const PlantFilter(searchQuery: '  ').hasActiveFilters, isFalse);
      expect(const PlantFilter(searchQuery: 'a').hasActiveFilters, isTrue);
      expect(const PlantFilter(room: 'Patio').hasActiveFilters, isTrue);
      expect(const PlantFilter(lightLevel: LightLevel.low).hasActiveFilters, isTrue);
      expect(const PlantFilter(dueStatus: DueStatus.overdue).hasActiveFilters, isTrue);
      expect(const PlantFilter(includeArchived: true).hasActiveFilters, isTrue);
    });

    test('copyWith clears nullable filters properly', () {
      const f = PlantFilter(
        room: 'Kitchen',
        lightLevel: LightLevel.low,
        dueStatus: DueStatus.dueToday,
      );
      final cleared = f.copyWith(
        clearRoom: true,
        clearLightLevel: true,
        clearDueStatus: true,
      );
      expect(cleared.hasActiveFilters, isFalse);
    });
  });

  group('PlantQueryEngine sorting', () {
    test('dueSoonest orders overdue, dueToday, upcoming', () {
      final res = PlantQueryEngine.apply(
        items,
        const PlantFilter(sort: PlantSort.dueSoonest),
      );
      expect(res.map((e) => e.plant.id).toList(), [1, 3, 2]);
    });

    test('nameAsc and nameDesc sort alphabetically', () {
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.nameAsc))
            .map((e) => e.plant.name)
            .toList(),
        ['Aloe', 'Boston Fern', 'Snake Plant'],
      );
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.nameDesc))
            .map((e) => e.plant.name)
            .toList(),
        ['Snake Plant', 'Boston Fern', 'Aloe'],
      );
    });

    test('roomAsc sorts by room name', () {
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.roomAsc))
            .map((e) => e.plant.room)
            .toList(),
        ['Bedroom', 'Kitchen', 'Living room'],
      );
    });

    test('recentlyAdded sorts newest createdAt first', () {
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.recentlyAdded))
            .map((e) => e.plant.id)
            .toList(),
        [3, 2, 1],
      );
    });

    test('recentlyWatered puts most recent first and null last', () {
      expect(
        PlantQueryEngine.apply(items, const PlantFilter(sort: PlantSort.recentlyWatered))
            .map((e) => e.plant.id)
            .toList(),
        [2, 1, 3],
      );
    });

    test('distinctRooms and countByRoom ignore archived plants', () {
      final plants = items.map((e) => e.plant).toList();
      expect(
        PlantQueryEngine.distinctRooms(plants),
        ['Bedroom', 'Kitchen', 'Living room'],
      );
      expect(PlantQueryEngine.countByRoom(plants), {
        'Bedroom': 1,
        'Kitchen': 1,
        'Living room': 1,
      });
    });

    test('PlantSort labels are readable', () {
      for (final s in PlantSort.values) {
        expect(s.label.isNotEmpty, isTrue);
      }
    });
  });
}
