import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/leaf_icons.dart';

/// About, privacy statement, and bundled open-source asset licences.
class AboutLicencesScreen extends StatelessWidget {
  const AboutLicencesScreen({super.key});

  Future<void> _showAssetLicence(
    BuildContext context, {
    required String title,
    required String assetPath,
  }) async {
    String text;
    try {
      text = await rootBundle.loadString(assetPath);
    } on Object {
      text = 'Licence file bundled at $assetPath.';
    }
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: double.maxFinite,
          height: 320,
          child: SingleChildScrollView(
            child: SelectableText(
              text,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
          icon: const PhosphorIcon(PhosphorIconsRegular.arrowLeft, size: 22),
        ),
        title: const Text('About & licences'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(LeafTheme.screenPadding),
        children: [
          Card(
            color: scheme.surfaceContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: LeafColors.sage.withValues(alpha: 0.35),
                        ),
                        child: Center(
                          child: LeafIcons.duotone(
                            PhosphorIconsDuotone.leaf,
                            size: 26,
                            primaryColor: scheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'LeafLog',
                            style: theme.textTheme.headlineSmall,
                          ),
                          Text(
                            'Version 1.0.0+1',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'A calm, offline-first plant-care tracker. LeafLog stores all plants, schedules, care logs, growth notes, and settings exclusively on your device — no accounts, no analytics, no network sync.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text('Design assets & licences', style: theme.textTheme.titleMedium),
          const SizedBox(height: 10),
          Card(
            color: scheme.surfaceContainer,
            child: Column(
              children: [
                ListTile(
                  leading: const PhosphorIcon(PhosphorIconsRegular.fileText),
                  title: const Text('Fraunces typeface'),
                  subtitle: const Text('SIL Open Font License 1.1'),
                  onTap: () => _showAssetLicence(
                    context,
                    title: 'Fraunces — SIL OFL 1.1',
                    assetPath: 'assets/licenses/OFL_Fraunces.txt',
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const PhosphorIcon(PhosphorIconsRegular.fileText),
                  title: const Text('DM Sans typeface'),
                  subtitle: const Text('SIL Open Font License 1.1'),
                  onTap: () => _showAssetLicence(
                    context,
                    title: 'DM Sans — SIL OFL 1.1',
                    assetPath: 'assets/licenses/OFL_DMSans.txt',
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const PhosphorIcon(PhosphorIconsRegular.fileText),
                  title: const Text('Phosphor Icons'),
                  subtitle: const Text('MIT License'),
                  onTap: () => _showAssetLicence(
                    context,
                    title: 'Phosphor Icons — MIT License',
                    assetPath: 'assets/licenses/LICENSE_Phosphor.txt',
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const PhosphorIcon(PhosphorIconsRegular.sparkle),
                  title: const Text('Botanical illustrations'),
                  subtitle: const Text(
                    'Original procedural CustomPainter artwork in LeafLog',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => showLicensePage(
              context: context,
              applicationName: 'LeafLog',
              applicationVersion: '1.0.0+1',
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.info, size: 18),
            label: const Text('Open-source package licences'),
          ),
        ],
      ),
    );
  }
}
