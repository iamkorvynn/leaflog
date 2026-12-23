import 'package:material_ui/material_ui.dart';
import 'phosphor_shim.dart';

import '../theme/leaflog_colors.dart';
import 'animated_primitives.dart';
import 'leaf_icons.dart';

/// Stat tile following DESIGN.md: Card.filled with duotone Phosphor icon in a
/// sage circle and metric (optional animated integer counter).
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.icon,
    required this.label,
    this.valueText,
    this.counterValue,
    this.counterSuffix = '',
    this.accentColor,
    this.subtitle,
  });

  final PhosphorIconData icon;
  final String label;
  final String? valueText;
  final int? counterValue;
  final String counterSuffix;
  final Color? accentColor;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      color: scheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (accentColor ?? LeafColors.sage).withValues(
                  alpha: isDark ? 0.24 : 0.28,
                ),
              ),
              child: Center(
                child: LeafIcons.duotone(
                  icon,
                  size: 20,
                  primaryColor: accentColor ?? scheme.primary,
                  secondaryColor: LeafColors.sage,
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (counterValue != null)
              AnimatedCounter(
                value: counterValue!,
                suffix: counterSuffix,
                style: theme.textTheme.titleLarge,
              )
            else
              Text(
                valueText ?? '—',
                style: theme.textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            const SizedBox(height: 2),
            Text(
              label,
              style: theme.textTheme.labelSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle!,
                style: theme.textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
