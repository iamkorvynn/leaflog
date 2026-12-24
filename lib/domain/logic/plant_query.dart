import '../models/due_status.dart';
import '../models/light_level.dart';
import '../models/plant_records.dart';

/// Sort options for the Plants list/grid screen.
enum PlantSort {
  dueSoonest,
  nameAsc,
  nameDesc,
  roomAsc,
  recentlyAdded,
  recentlyWatered;

  String get label {
    switch (this) {
      case PlantSort.dueSoonest:
        return 'Due soonest';
      case PlantSort.nameAsc:
        return 'Name (A–Z)';
      case PlantSort.nameDesc:
        return 'Name (Z–A)';
      case PlantSort.roomAsc:
        return 'Room';
      case PlantSort.recentlyAdded:
        return 'Recently added';
      case PlantSort.recentlyWatered:
        return 'Recently watered';
    }
  }
}

/// Filter criteria for searching and slicing the user's plants.
class PlantFilter {
  const PlantFilter({
    this.searchQuery = '',
    this.room,
    this.lightLevel,
    this.dueStatus,
    this.includeArchived = false,
    this.sort = PlantSort.dueSoonest,
  });

  final String searchQuery;
  final String? room;
  final LightLevel? lightLevel;
  final DueStatus? dueStatus;
  final bool includeArchived;
  final PlantSort sort;

  bool get hasActiveFilters =>
      searchQuery.trim().isNotEmpty ||
      (room != null && room!.trim().isNotEmpty) ||
      lightLevel != null ||
      dueStatus != null ||
      includeArchived;

  PlantFilter copyWith({
    String? searchQuery,
    String? room,
    bool clearRoom = false,
    LightLevel? lightLevel,
    bool clearLightLevel = false,
    DueStatus? dueStatus,
    bool clearDueStatus = false,
    bool? includeArchived,
    PlantSort? sort,
  }) {
    return PlantFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      room: clearRoom ? null : (room ?? this.room),
      lightLevel: clearLightLevel ? null : (lightLevel ?? this.lightLevel),
      dueStatus: clearDueStatus ? null : (dueStatus ?? this.dueStatus),
      includeArchived: includeArchived ?? this.includeArchived,
      sort: sort ?? this.sort,
    );
  }
}

/// Pure filtering, searching, sorting, and room grouping utilities.
abstract final class PlantQueryEngine {
  static List<PlantWithSummary> apply(
    List<PlantWithSummary> items,
    PlantFilter filter,
  ) {
    final query = filter.searchQuery.trim().toLowerCase();
    final roomFilter = filter.room?.trim().toLowerCase();

    final filtered = items.where((item) {
      final plant = item.plant;

      if (!filter.includeArchived && plant.isArchived) {
        return false;
      }

      if (roomFilter != null && roomFilter.isNotEmpty) {
        if (plant.displayRoom.toLowerCase() != roomFilter) {
          return false;
        }
      }

      if (filter.lightLevel != null && plant.lightLevel != filter.lightLevel) {
        return false;
      }

      if (filter.dueStatus != null && item.primaryStatus != filter.dueStatus) {
        return false;
      }

      if (query.isNotEmpty) {
        final nameMatch = plant.name.toLowerCase().contains(query);
        final speciesMatch =
            plant.species?.toLowerCase().contains(query) ?? false;
        final roomMatch = plant.displayRoom.toLowerCase().contains(query);
        final notesMatch = plant.notes?.toLowerCase().contains(query) ?? false;
        if (!nameMatch && !speciesMatch && !roomMatch && !notesMatch) {
          return false;
        }
      }

      return true;
    }).toList();

    filtered.sort((a, b) => _compare(a, b, filter.sort));
    return filtered;
  }

  static int _compare(PlantWithSummary a, PlantWithSummary b, PlantSort sort) {
    switch (sort) {
      case PlantSort.nameAsc:
        return a.plant.name.toLowerCase().compareTo(b.plant.name.toLowerCase());
      case PlantSort.nameDesc:
        return b.plant.name.toLowerCase().compareTo(a.plant.name.toLowerCase());
      case PlantSort.roomAsc:
        final roomCmp = a.plant.displayRoom
            .toLowerCase()
            .compareTo(b.plant.displayRoom.toLowerCase());
        if (roomCmp != 0) return roomCmp;
        return a.plant.name.toLowerCase().compareTo(b.plant.name.toLowerCase());
      case PlantSort.recentlyAdded:
        final cmp = b.plant.createdAt.compareTo(a.plant.createdAt);
        if (cmp != 0) return cmp;
        return a.plant.name.toLowerCase().compareTo(b.plant.name.toLowerCase());
      case PlantSort.recentlyWatered:
        final aWater = a.plant.lastWateredAt;
        final bWater = b.plant.lastWateredAt;
        if (aWater == null && bWater == null) {
          return a.plant.name.toLowerCase().compareTo(b.plant.name.toLowerCase());
        }
        if (aWater == null) return 1;
        if (bWater == null) return -1;
        return bWater.compareTo(aWater);
      case PlantSort.dueSoonest:
        final rankCmp =
            a.primaryStatus.urgencyRank.compareTo(b.primaryStatus.urgencyRank);
        if (rankCmp != 0) return rankCmp;
        final aDue = a.nextWaterDue;
        final bDue = b.nextWaterDue;
        if (aDue != null && bDue != null) {
          final dueCmp = aDue.compareTo(bDue);
          if (dueCmp != 0) return dueCmp;
        } else if (aDue != null) {
          return -1;
        } else if (bDue != null) {
          return 1;
        }
        return a.plant.name.toLowerCase().compareTo(b.plant.name.toLowerCase());
    }
  }

  /// Extracts distinct non-empty room names sorted alphabetically.
  static List<String> distinctRooms(List<PlantRecord> plants) {
    final rooms = <String>{};
    for (final p in plants) {
      if (p.isArchived) continue;
      final r = p.room?.trim();
      if (r != null && r.isNotEmpty) {
        rooms.add(r);
      }
    }
    return rooms.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  }

  /// Counts non-archived plants per room.
  static Map<String, int> countByRoom(List<PlantRecord> plants) {
    final counts = <String, int>{};
    for (final p in plants) {
      if (p.isArchived) continue;
      final room = p.displayRoom;
      counts[room] = (counts[room] ?? 0) + 1;
    }
    final sortedEntries = counts.entries.toList()
      ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));
    return Map<String, int>.fromEntries(sortedEntries);
  }
}
