import 'package:material_ui/material_ui.dart';

import '../domain/logic/seasonal_logic.dart';
import '../domain/models/care_action.dart';
import '../domain/models/seasonal_records.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/seasonal_widgets.dart';

/// Opens the seasonal care guide modal sheet listing all four seasons.
Future<void> showSeasonGuide(
  BuildContext context, {
  Hemisphere hemisphere = Hemisphere.northern,
  Season? currentSeason,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) =>
        SeasonGuideSheet(hemisphere: hemisphere, currentSeason: currentSeason),
  );
}

/// Secondary reference panel detailing all four meteorological seasons,
/// hemisphere month spans, care priorities, and watering/fertilizing pacing.
class SeasonGuideSheet extends StatelessWidget {
  const SeasonGuideSheet({
    super.key,
    this.hemisphere = Hemisphere.northern,
    this.currentSeason,
  });

  final Hemisphere hemisphere;
  final Season? currentSeason;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      top: false,
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (context, scrollController) {
          return ListView(
            controller: scrollController,
            padding: EdgeInsets.fromLTRB(
              LeafTheme.screenPadding,
              4,
              LeafTheme.screenPadding,
              bottomInset + 24,
            ),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Seasonal care guide',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${hemisphere.label} hemisphere · Meteorological seasons',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close guide',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const PhosphorIcon(PhosphorIconsRegular.x, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < Season.values.length; i++) ...[
                if (i > 0) const SizedBox(height: 12),
                FadeSlideEntrance(
                  delay: Duration(milliseconds: i * 40),
                  child: _SeasonGuideCard(
                    season: Season.values[i],
                    hemisphere: hemisphere,
                    isCurrent: Season.values[i] == currentSeason,
                  ),
                ),
              ],
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonal(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SeasonGuideCard extends StatelessWidget {
  const _SeasonGuideCard({
    required this.season,
    required this.hemisphere,
    required this.isCurrent,
  });

  final Season season;
  final Hemisphere hemisphere;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final monthsLabel = SeasonalLogic.seasonMonthsLabel(season, hemisphere);
    final waterMult = formatSeasonMultiplier(
      SeasonalLogic.intervalMultiplier(season, CareActionType.water),
    );
    final feedMult = formatSeasonMultiplier(
      SeasonalLogic.intervalMultiplier(season, CareActionType.fertilize),
    );

    return Card(
      color: isCurrent
          ? scheme.primaryContainer.withValues(alpha: 0.55)
          : scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
        side: BorderSide(
          color: isCurrent
              ? scheme.primary.withValues(alpha: 0.35)
              : scheme.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LeafColors.sage.withValues(alpha: 0.28),
                  ),
                  child: Center(
                    child: LeafIcons.duotone(
                      seasonDuotoneIcon(season),
                      size: 20,
                      primaryColor: scheme.primary,
                      secondaryColor: LeafColors.sage,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(season.label, style: theme.textTheme.titleMedium),
                      Text(
                        monthsLabel,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isCurrent) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Now',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onPrimary,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            Text(season.description, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _PaceChip(
                  icon: PhosphorIconsRegular.drop,
                  label: 'Water $waterMult',
                ),
                _PaceChip(
                  icon: PhosphorIconsRegular.flask,
                  label: 'Fertilize $feedMult',
                ),
              ],
            ),
            const SizedBox(height: 10),
            for (var i = 0; i < season.careFocus.length; i++) ...[
              if (i > 0) const SizedBox(height: 5),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: PhosphorIcon(
                      PhosphorIconsRegular.check,
                      size: 13,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      season.careFocus[i],
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PaceChip extends StatelessWidget {
  const _PaceChip({required this.icon, required this.label});

  final PhosphorIconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(icon, size: 14, color: scheme.onSurfaceVariant),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurface,
                letterSpacing: 0.1,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
