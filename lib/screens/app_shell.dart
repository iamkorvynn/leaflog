import 'package:material_ui/material_ui.dart';
import '../widgets/phosphor_shim.dart';

import '../state/leaflog_controller.dart';
import '../widgets/animated_primitives.dart';
import 'add_edit_plant_screen.dart';
import 'home_screen.dart';
import 'plants_screen.dart';
import 'settings_screen.dart';
import 'today_screen.dart';

/// Main Material 3 NavigationBar shell: Home, Plants, Today (with due badge),
/// and Profile. Extended terracotta FAB "Add plant" appears on Home and Plants.
class AppShell extends StatefulWidget {
  const AppShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _index;
  String? _pendingRoomFilter;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  void _navigateToTab(int tab) {
    setState(() => _index = tab);
  }

  void _selectRoom(String room) {
    setState(() => _pendingRoomFilter = room);
  }

  Future<void> _openAddPlant() async {
    await Navigator.of(context).push(
      LeafPageRoute(
        slideFromBottom: true,
        builder: (_) => const AddEditPlantScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final dueCount = controller.totalActionableCount;
    final showFab = _index == 0 || _index == 1;

    final screens = [
      HomeScreen(
        onNavigateTab: _navigateToTab,
        onSelectRoom: _selectRoom,
      ),
      PlantsScreen(
        initialRoomFilter: _pendingRoomFilter,
        onInitialRoomConsumed: () {
          if (_pendingRoomFilter != null) {
            setState(() => _pendingRoomFilter = null);
          }
        },
      ),
      const TodayScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(
          key: ValueKey(_index),
          child: screens[_index],
        ),
      ),
      floatingActionButton: showFab
          ? FloatingActionButton.extended(
              onPressed: _openAddPlant,
              icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 20),
              label: const Text('Add plant'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _navigateToTab,
        destinations: [
          const NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.house),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.house),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.plant),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.plant),
            label: 'Plants',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: dueCount > 0,
              label: Text('$dueCount'),
              child: const PhosphorIcon(PhosphorIconsRegular.calendarCheck),
            ),
            selectedIcon: Badge(
              isLabelVisible: dueCount > 0,
              label: Text('$dueCount'),
              child: const PhosphorIcon(PhosphorIconsFill.calendarCheck),
            ),
            label: 'Today',
          ),
          const NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.user),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.user),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
