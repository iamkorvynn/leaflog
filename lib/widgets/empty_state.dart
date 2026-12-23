import 'package:material_ui/material_ui.dart';
import 'phosphor_shim.dart';

import 'animated_primitives.dart';
import 'leaf_illustrations.dart';

/// Standard LeafLog empty state pattern:
/// botanical illustration + Fraunces headline + one-line description + 1 CTA.
class LeafEmptyState extends StatelessWidget {
  const LeafEmptyState({
    super.key,
    required this.illustration,
    required this.title,
    required this.message,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    this.floatIllustration = true,
  });

  final LeafIllustrationKind illustration;
  final String title;
  final String message;
  final String? actionLabel;
  final PhosphorIconData? actionIcon;
  final VoidCallback? onAction;
  final bool floatIllustration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final art = LeafIllustration(kind: illustration, size: 176);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FadeSlideEntrance(
              offsetY: 10,
              child: floatIllustration ? GentleFloat(child: art) : art,
            ),
            const SizedBox(height: 20),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 60),
              child: Text(
                title,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 110),
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 22),
              FadeSlideEntrance(
                delay: const Duration(milliseconds: 160),
                child: BouncyPress(
                  onTap: onAction,
                  child: FilledButton.icon(
                    onPressed: onAction,
                    icon: PhosphorIcon(
                      actionIcon ?? PhosphorIconsRegular.plus,
                      size: 18,
                    ),
                    label: Text(actionLabel!),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
