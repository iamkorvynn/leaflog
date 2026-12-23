import 'package:material_ui/material_ui.dart';

import '../domain/logic/digest_logic.dart';
import '../domain/models/digest_records.dart';
import '../theme/leaflog_colors.dart';
import 'animated_primitives.dart';
import 'phosphor_shim.dart';

/// Banner showing headline, quiet-now state, and next delivery time.
class NextDigestBanner extends StatelessWidget {
  const NextDigestBanner({super.key, required this.summary});

  final DigestSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.filled(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PhosphorIcon(
              summary.isQuietNow
                  ? PhosphorIconsDuotone.bellSlash
                  : PhosphorIconsDuotone.bell,
              size: 28,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(DigestLogic.headline(summary),
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    summary.isQuietNow
                        ? 'Quiet hours are on right now.'
                        : 'Next digest ${DigestLogic.formatDateTime(summary.nextDelivery)}.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            AnimatedCounter(
              value: summary.items.length,
              style: theme.textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// One digest line.
class DigestItemTile extends StatelessWidget {
  const DigestItemTile({super.key, required this.item});

  final DigestItem item;

  @override
  Widget build(BuildContext context) {
    final overdue = item.overdueDays > 0;
    return Card.outlined(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: overdue
              ? LeafColors.tertiary.withValues(alpha: 0.3)
              : LeafColors.sage.withValues(alpha: 0.35),
          child: PhosphorIcon(
            overdue
                ? PhosphorIconsFill.warningCircle
                : PhosphorIconsRegular.calendarCheck,
            size: 18,
          ),
        ),
        title: Text('${item.actionLabel} ${item.plantName}',
            maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(item.dueLabel),
      ),
    );
  }
}

/// Card grouping quiet-hours controls.
class QuietHoursCard extends StatelessWidget {
  const QuietHoursCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: child,
      ),
    );
  }
}
