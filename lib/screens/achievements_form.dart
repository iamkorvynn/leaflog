import 'package:material_ui/material_ui.dart';

import '../domain/models/achievements_records.dart';
import '../widgets/achievements_widgets.dart';
import '../widgets/phosphor_shim.dart';

/// Detail sheet for one achievement.
Future<void> showAchievementDetailSheet(
  BuildContext context, {
  required AchievementProgress progress,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final definition = progress.definition;
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PhosphorIcon(
                  progress.isUnlocked
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsRegular.sparkle,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(definition.title,
                      style: theme.textTheme.headlineSmall),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(definition.description, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 16),
            AchievementTile(progress: progress),
            const SizedBox(height: 12),
            Text(
              progress.isUnlocked
                  ? 'Unlocked${progress.unlockedAt == null ? '' : ' on ${progress.unlockedAt!.year}-${progress.unlockedAt!.month.toString().padLeft(2, '0')}-${progress.unlockedAt!.day.toString().padLeft(2, '0')}'}'
                  : '${progress.remaining} ${definition.unitLabel} to go.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Keep growing'),
              ),
            ),
          ],
        ),
      );
    },
  );
}
