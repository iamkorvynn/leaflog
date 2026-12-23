import 'package:material_ui/material_ui.dart';

import '../domain/logic/export_logic.dart';
import '../domain/models/export_records.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Row for one CSV export kind.
class CsvKindTile extends StatelessWidget {
  const CsvKindTile({
    super.key,
    required this.kind,
    required this.rowCount,
    required this.onTap,
  });

  final CsvExportKind kind;
  final int rowCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: ListTile(
        leading: const PhosphorIcon(PhosphorIconsRegular.fileText, size: 22),
        title: Text(kind.label),
        subtitle: Text('${kind.description} · $rowCount rows'),
        trailing:
            const PhosphorIcon(PhosphorIconsRegular.caretRight, size: 18),
        onTap: onTap,
      ),
    );
  }
}

/// Validation result card: success check or error list.
class BackupValidationCard extends StatelessWidget {
  const BackupValidationCard({super.key, required this.info});

  final BackupInfo info;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.filled(
      color: info.isValid
          ? theme.colorScheme.primaryContainer
          : theme.colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PhosphorIcon(
                  info.isValid
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsFill.warningCircle,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    info.isValid
                        ? 'Backup looks good'
                        : 'Backup cannot be imported',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (info.isValid)
                  AnimatedCounter(
                    value: info.totalRecords,
                    style: theme.textTheme.titleMedium,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            for (final line in ExportLogic.restorePreviewLines(info))
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text('• $line', style: theme.textTheme.bodySmall),
              ),
          ],
        ),
      ),
    );
  }
}
