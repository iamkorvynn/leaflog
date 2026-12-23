import 'package:material_ui/material_ui.dart';

import '../state/leaflog_controller.dart';
import '../theme/leaflog_colors.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/leaf_icons.dart';
import '../widgets/phosphor_shim.dart';
import 'about_licences_screen.dart';
import 'achievements_screen.dart';
import 'deepstats_screen.dart';
import 'digest_screen.dart';
import 'export_screen.dart';
import 'fertilizer_screen.dart';
import 'health_screen.dart';
import 'history_stats_screen.dart';
import 'light_screen.dart';
import 'pest_screen.dart';
import 'propagation_screen.dart';
import 'seasonal_screen.dart';
import 'tags_screen.dart';
import 'weather_screen.dart';
import 'wishlist_screen.dart';

class _HubEntry {
  const _HubEntry({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.builder,
  });

  final PhosphorIconData icon;
  final String title;
  final String subtitle;
  final WidgetBuilder builder;
}

/// Hub screen linking to LeafLog's garden utilities, stats, and information.
class GardenHubScreen extends StatelessWidget {
  const GardenHubScreen({super.key});

  List<_HubEntry> _entries() => [
    _HubEntry(
      icon: PhosphorIconsDuotone.leaf,
      title: 'Health history',
      subtitle: 'Track plant health scores and trends over time',
      builder: (_) => const HealthScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.cloudRain,
      title: 'Weather & forecast',
      subtitle: 'Log local weather and adjust watering schedules',
      builder: (_) => const WeatherScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsRegular.calendarBlank,
      title: 'Seasonal calendar',
      subtitle: 'Season progress, care focus, and next 60 days',
      builder: (_) => const SeasonalScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.flask,
      title: 'Fertilizer calculator',
      subtitle: 'Calculate dilution doses and log feedings',
      builder: (_) => const FertilizerScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.sun,
      title: 'Light log',
      subtitle: 'Log daily light exposure and check adequacy',
      builder: (_) => const LightScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsFill.warningCircle,
      title: 'Pests & disease',
      subtitle: 'Track incidents, treatments, and recovery',
      builder: (_) => const PestScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.plant,
      title: 'Propagation',
      subtitle: 'Track cuttings, divisions, and rooting progress',
      builder: (_) => const PropagationScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsRegular.list,
      title: 'Tags & bulk actions',
      subtitle: 'Group plants into collections and act in bulk',
      builder: (_) => const TagsScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsRegular.sparkle,
      title: 'Wishlist',
      subtitle: 'Plants you hope to bring home, with target prices',
      builder: (_) => const WishlistScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.fire,
      title: 'Streaks & achievements',
      subtitle: 'Care streaks and milestones from your own history',
      builder: (_) => const AchievementsScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.bell,
      title: 'Reminder digest',
      subtitle: 'Daily care summary with quiet hours',
      builder: (_) => const DigestScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsRegular.export,
      title: 'Export & backup',
      subtitle: 'CSV export and backup restore validation',
      builder: (_) => const ExportScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.chartBar,
      title: 'Deep statistics',
      subtitle: 'Per-room, per-species, and adherence trends',
      builder: (_) => const DeepStatsScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.chartBar,
      title: 'History & stats',
      subtitle: 'Weekly care rhythm, streaks, and past actions',
      builder: (_) => const HistoryStatsScreen(),
    ),
    _HubEntry(
      icon: PhosphorIconsDuotone.info,
      title: 'About & licences',
      subtitle: 'Privacy overview, fonts, and icon attributions',
      builder: (_) => const AboutLicencesScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final totalPlants = controller.plants.length;
    final activeCount = controller.activePlants.length;
    final entries = _entries();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
          icon: const PhosphorIcon(PhosphorIconsRegular.arrowLeft, size: 22),
        ),
        title: const Text('Garden tools'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          LeafTheme.screenPadding,
          12,
          LeafTheme.screenPadding,
          36,
        ),
        children: [
          FadeSlideEntrance(
            child: Card(
              color: scheme.primaryContainer.withValues(alpha: 0.58),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: LeafColors.sage.withValues(alpha: 0.35),
                      ),
                      child: Center(
                        child: LeafIcons.duotone(
                          PhosphorIconsDuotone.pottedPlant,
                          size: 26,
                          primaryColor: scheme.onPrimaryContainer,
                          secondaryColor: LeafColors.sage,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your garden',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.onPrimaryContainer.withValues(
                                alpha: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              AnimatedCounter(
                                value: totalPlants,
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: scheme.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                totalPlants == 1 ? 'plant' : 'plants',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: scheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            totalPlants == 0
                                ? 'Add a plant anytime to start tracking care.'
                                : '$activeCount active in your local collection',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onPrimaryContainer.withValues(
                                alpha: 0.85,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: LeafTheme.sectionGap),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text('Tools', style: theme.textTheme.titleLarge),
          ),
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            FadeSlideEntrance(
              delay: Duration(milliseconds: 40 * (i + 1)),
              child: _HubEntryTile(entry: entries[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _HubEntryTile extends StatelessWidget {
  const _HubEntryTile({required this.entry});

  final _HubEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return BouncyPress(
      onTap: () {
        Navigator.of(context).push(LeafPageRoute(builder: entry.builder));
      },
      child: Card(
        color: scheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LeafTheme.radiusCard),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: LeafColors.sage.withValues(alpha: 0.28),
                ),
                child: Center(
                  child: LeafIcons.duotone(
                    entry.icon,
                    size: 22,
                    primaryColor: scheme.primary,
                    secondaryColor: LeafColors.sage,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(entry.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      entry.subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              PhosphorIcon(
                PhosphorIconsRegular.caretRight,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
