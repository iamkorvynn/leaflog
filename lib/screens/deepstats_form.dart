import 'package:material_ui/material_ui.dart';

import '../domain/models/deepstats_records.dart';
import '../domain/models/plant_records.dart';
import '../widgets/phosphor_shim.dart';

/// Detail sheet listing the plants in one room.
Future<void> showRoomDetailSheet(
  BuildContext context, {
  required RoomStats stats,
  required List<PlantRecord> plants,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(stats.room, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(
              '${stats.plantCount} plants · ${stats.avgHealthPercent}% '
              'average health · ${stats.overdueCount} overdue',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            if (plants.isEmpty)
              const Text('No active plants in this room.')
            else
              for (final plant in plants)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading:
                      const PhosphorIcon(PhosphorIconsRegular.plant, size: 20),
                  title: Text(plant.name,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text(plant.species ?? plant.lightLevel.label),
                ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      );
    },
  );
}
