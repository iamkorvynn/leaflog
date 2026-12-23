import 'package:material_ui/material_ui.dart';

import '../data/export_repository.dart';
import '../domain/logic/backup_serializer.dart';
import '../domain/logic/export_logic.dart';
import '../domain/models/export_records.dart';
import '../state/leaflog_controller.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/export_widgets.dart';
import '../widgets/phosphor_shim.dart';
import 'export_form.dart';

/// CSV export plus backup version info and restore validation.
class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key});

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  final _backupController = TextEditingController();
  BackupInfo? _info;
  bool _importing = false;

  @override
  void dispose() {
    _backupController.dispose();
    super.dispose();
  }

  int _rowCount(CsvExportKind kind, LeafLogController controller) {
    return switch (kind) {
      CsvExportKind.plants => controller.plants.length,
      CsvExportKind.careLogs => controller.logs.length,
      CsvExportKind.growthNotes => controller.growthNotes.length,
    };
  }

  Future<void> _import() async {
    final controller = LeafLogScope.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Replace all data?'),
        content: const Text(
          'Importing this backup replaces every plant, schedule, log, '
          'and note currently in LeafLog.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Import'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _importing = true);
    final result =
        await controller.importBackupJson(_backupController.text);
    if (!mounted) return;
    setState(() => _importing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.isValid
            ? 'Backup imported.'
            : 'Import failed: ${result.errors.join(' ')}'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Export & backup')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          FadeSlideEntrance(
            child: Text('CSV export', style: theme.textTheme.titleLarge),
          ),
          const SizedBox(height: 4),
          Text(
            'Generate spreadsheet-ready CSV from your on-device data.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < CsvExportKind.values.length; i++)
            FadeSlideEntrance(
              delay: Duration(milliseconds: 40 * i),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: CsvKindTile(
                  kind: CsvExportKind.values[i],
                  rowCount: _rowCount(CsvExportKind.values[i], controller),
                  onTap: () async {
                    final csv = await controller.repository
                        .exportCsv(CsvExportKind.values[i]);
                    if (!context.mounted) return;
                    await showCsvSheet(
                      context,
                      kind: CsvExportKind.values[i],
                      csv: csv,
                    );
                  },
                ),
              ),
            ),
          const SizedBox(height: 20),
          Text('Backup restore check', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            '${ExportLogic.backupVersionLabel(kLeafLogBackupSchemaVersion)}. '
            'Paste a backup below to validate it before importing — '
            'validation never changes your data.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _backupController,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: 'Backup JSON',
              hintText: 'Paste a LeafLog backup here',
              border: OutlineInputBorder(),
              prefixIcon:
                  PhosphorIcon(PhosphorIconsRegular.fileText, size: 18),
            ),
            onChanged: (_) => setState(() => _info = null),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.tonal(
                  onPressed: () => setState(() {
                    _info = controller.repository
                        .validateBackup(_backupController.text);
                  }),
                  child: const Text('Validate backup'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed:
                      (_info?.isValid == true && !_importing) ? _import : null,
                  child: Text(_importing ? 'Importing…' : 'Import backup'),
                ),
              ),
            ],
          ),
          if (_info != null) ...[
            const SizedBox(height: 16),
            FadeSlideEntrance(child: BackupValidationCard(info: _info!)),
          ],
        ],
      ),
    );
  }
}
