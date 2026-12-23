import 'package:material_ui/material_ui.dart';

import '../domain/logic/digest_logic.dart';
import '../domain/models/digest_records.dart';

/// Sheet with the full plain-text digest, selectable for copying.
Future<void> showDigestPreviewSheet(
  BuildContext context, {
  required DigestSummary summary,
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
            Text('Digest preview', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: SelectableText(
                DigestLogic.digestText(summary),
                style: theme.textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Long-press the text to copy it into another app.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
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
