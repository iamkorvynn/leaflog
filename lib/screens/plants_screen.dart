import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../domain/logic/plant_query.dart';
import '../domain/models/due_status.dart';
import '../domain/models/light_level.dart';
import '../state/leaflog_controller.dart';
import '../theme/leaflog_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/plant_card.dart';
import 'add_edit_plant_screen.dart';
import 'plant_detail_screen.dart';
import 'tags_screen.dart';
import 'wishlist_screen.dart';

/// Plants collection screen with search, room chips, light/due filters,
/// sorting, grid/list toggle, and empty/no-results states.
class PlantsScreen extends StatefulWidget {
  const PlantsScreen({
    super.key,
    this.initialRoomFilter,
    this.onInitialRoomConsumed,
  });

  final String? initialRoomFilter;
  final VoidCallback? onInitialRoomConsumed;

  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
  final TextEditingController _searchController = TextEditingController();
  PlantFilter _filter = const PlantFilter();
  bool _gridView = true;

  @override
  void initState() {
    super.initState();
    if (widget.initialRoomFilter != null) {
      _filter = _filter.copyWith(room: widget.initialRoomFilter);
    }
  }

  @override
  void didUpdateWidget(covariant PlantsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialRoomFilter != null &&
        widget.initialRoomFilter != oldWidget.initialRoomFilter) {
      setState(() {
        _filter = _filter.copyWith(room: widget.initialRoomFilter);
      });
      widget.onInitialRoomConsumed?.call();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() => _filter = const PlantFilter());
  }

  Future<void> _openFilterSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final theme = Theme.of(context);
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Filter & sort', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 18),
                  Text('Sort by', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final sort in PlantSort.values)
                        ChoiceChip(
                          label: Text(sort.label),
                          selected: _filter.sort == sort,
                          onSelected: (_) {
                            setState(() => _filter = _filter.copyWith(sort: sort));
                            setModalState(() {});
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text('Light level', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final level in LightLevel.values)
                        FilterChip(
                          label: Text(level.label),
                          selected: _filter.lightLevel == level,
                          onSelected: (selected) {
                            setState(() {
                              _filter = selected
                                  ? _filter.copyWith(lightLevel: level)
                                  : _filter.copyWith(clearLightLevel: true);
                            });
                            setModalState(() {});
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text('Due status', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final status in const [
                        DueStatus.overdue,
                        DueStatus.dueToday,
                        DueStatus.dueSoon,
                        DueStatus.upcoming,
                        DueStatus.snoozed,
                      ])
                        FilterChip(
                          label: Text(status.label),
                          selected: _filter.dueStatus == status,
                          onSelected: (selected) {
                            setState(() {
                              _filter = selected
                                  ? _filter.copyWith(dueStatus: status)
                                  : _filter.copyWith(clearDueStatus: true);
                            });
                            setModalState(() {});
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Show archived plants'),
                    value: _filter.includeArchived,
                    onChanged: (value) {
                      setState(
                        () => _filter = _filter.copyWith(includeArchived: value),
                      );
                      setModalState(() {});
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _clearFilters();
                            Navigator.pop(sheetCtx);
                          },
                          child: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: () => Navigator.pop(sheetCtx),
                          child: const Text('Done'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final rooms = controller.distinctRooms;
    final allPlants = controller.plants;
    final results = controller.queryPlants(_filter);

    Future<void> openAddPlant() async {
      await Navigator.of(context).push(
        LeafPageRoute(
          slideFromBottom: true,
          builder: (_) => const AddEditPlantScreen(),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                LeafTheme.screenPadding,
                16,
                LeafTheme.screenPadding,
                12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('My plants', style: theme.textTheme.headlineMedium),
                        if (allPlants.isNotEmpty)
                          Row(
                            children: [
                              AnimatedCounter(
                                value: results.length,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                results.length == 1 ? ' plant' : ' plants',
                                style: theme.textTheme.bodySmall,
                              ),
                              if (_filter.sort != PlantSort.dueSoonest)
                                Text(
                                  ' · ${_filter.sort.label}',
                                  style: theme.textTheme.bodySmall,
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Wishlist',
                    onPressed: () => Navigator.of(context).push(
                      LeafPageRoute(builder: (_) => const WishlistScreen()),
                    ),
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.sparkle,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'Tags & bulk actions',
                    onPressed: () => Navigator.of(context).push(
                      LeafPageRoute(builder: (_) => const TagsScreen()),
                    ),
                    icon: const PhosphorIcon(
                      PhosphorIconsRegular.leaf,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: _gridView ? 'List view' : 'Grid view',
                    onPressed: () => setState(() => _gridView = !_gridView),
                    icon: PhosphorIcon(
                      _gridView
                          ? PhosphorIconsRegular.list
                          : PhosphorIconsRegular.squaresFour,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Badge(
                    isLabelVisible: _filter.lightLevel != null ||
                        _filter.dueStatus != null ||
                        _filter.includeArchived ||
                        _filter.sort != PlantSort.dueSoonest,
                    backgroundColor: scheme.tertiary,
                    child: IconButton.filledTonal(
                      tooltip: 'Filter & sort',
                      onPressed: _openFilterSheet,
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.slidersHorizontal,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (allPlants.isEmpty)
              Expanded(
                child: LeafEmptyState(
                  illustration: LeafIllustrationKind.emptyGarden,
                  title: 'Your shelf is empty',
                  message:
                      'Add your first plant to organize rooms, light, and care.',
                  actionLabel: 'Add plant',
                  onAction: openAddPlant,
                ),
              )
            else ...[
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: LeafTheme.screenPadding,
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (q) =>
                      setState(() => _filter = _filter.copyWith(searchQuery: q)),
                  decoration: InputDecoration(
                    hintText: 'Search name, species, or room…',
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(left: 14, right: 10),
                      child: PhosphorIcon(
                        PhosphorIconsRegular.magnifyingGlass,
                        size: 20,
                      ),
                    ),
                    prefixIconConstraints: const BoxConstraints(minWidth: 44),
                    suffixIcon: _filter.searchQuery.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            onPressed: () {
                              _searchController.clear();
                              setState(
                                () => _filter = _filter.copyWith(searchQuery: ''),
                              );
                            },
                            icon: const PhosphorIcon(
                              PhosphorIconsRegular.x,
                              size: 18,
                            ),
                          )
                        : null,
                  ),
                ),
              ),
              if (rooms.isNotEmpty || _filter.hasActiveFilters) ...[
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: LeafTheme.screenPadding,
                    ),
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _filter.room == null,
                        onSelected: (_) =>
                            setState(() => _filter = _filter.copyWith(clearRoom: true)),
                      ),
                      for (final room in rooms) ...[
                        const SizedBox(width: 8),
                        FilterChip(
                          label: Text(room),
                          selected: _filter.room == room,
                          onSelected: (selected) {
                            setState(() {
                              _filter = selected
                                  ? _filter.copyWith(room: room)
                                  : _filter.copyWith(clearRoom: true);
                            });
                          },
                        ),
                      ],
                      if (_filter.hasActiveFilters) ...[
                        const SizedBox(width: 8),
                        ActionChip(
                          label: const Text('Clear filters'),
                          onPressed: _clearFilters,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Expanded(
                child: results.isEmpty
                    ? LeafEmptyState(
                        illustration: LeafIllustrationKind.noResults,
                        title: 'No matching plants',
                        message:
                            'Try a different search term or clear your active filters.',
                        actionLabel: 'Clear filters',
                        actionIcon: PhosphorIconsRegular.x,
                        onAction: _clearFilters,
                      )
                    : _gridView
                        ? GridView.builder(
                            padding: const EdgeInsets.fromLTRB(
                              LeafTheme.screenPadding,
                              4,
                              LeafTheme.screenPadding,
                              104,
                            ),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: LeafTheme.cardGap,
                              mainAxisSpacing: LeafTheme.cardGap,
                              childAspectRatio: 0.72,
                            ),
                            itemCount: results.length,
                            itemBuilder: (context, index) {
                              final item = results[index];
                              return FadeSlideEntrance(
                                delay: Duration(milliseconds: 35 * (index % 6)),
                                child: PlantGridCard(
                                  summary: item,
                                  now: controller.now,
                                  onTap: () => Navigator.of(context).push(
                                    LeafPageRoute(
                                      builder: (_) => PlantDetailScreen(
                                        plantId: item.plant.id,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(
                              LeafTheme.screenPadding,
                              4,
                              LeafTheme.screenPadding,
                              104,
                            ),
                            itemCount: results.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = results[index];
                              return FadeSlideEntrance(
                                delay: Duration(milliseconds: 30 * (index % 8)),
                                child: PlantListCard(
                                  summary: item,
                                  now: controller.now,
                                  onTap: () => Navigator.of(context).push(
                                    LeafPageRoute(
                                      builder: (_) => PlantDetailScreen(
                                        plantId: item.plant.id,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
