import 'package:material_ui/material_ui.dart';

import '../data/wishlist_repository.dart';
import '../domain/logic/wishlist_logic.dart';
import '../domain/models/wishlist_records.dart';
import '../state/leaflog_controller.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/empty_state.dart';
import '../widgets/leaf_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import '../widgets/wishlist_widgets.dart';
import 'add_edit_plant_screen.dart';
import 'wishlist_form.dart';

enum _WishlistFilter { all, wanted, acquired }

/// Plants the user hopes to acquire, with priority and target budget.
class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  _WishlistFilter _filter = _WishlistFilter.all;

  @override
  Widget build(BuildContext context) {
    final controller = LeafLogScope.of(context);
    final repo = controller.repository;
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showWishlistForm(context),
        icon: const PhosphorIcon(PhosphorIconsBold.plus, size: 18),
        label: const Text('Add wish'),
      ),
      body: StreamBuilder<List<WishlistItemRecord>>(
        stream: repo.watchWishlistItems(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return LeafEmptyState(
              illustration: LeafIllustrationKind.noResults,
              title: 'Could not load wishlist',
              message: 'Something went wrong reading your wishlist.',
              actionLabel: 'Retry',
              onAction: () => setState(() {}),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final all = WishlistLogic.sortWishlist(snapshot.data!);
          if (all.isEmpty) {
            return LeafEmptyState(
              illustration: LeafIllustrationKind.emptyGarden,
              title: 'Your wishlist is empty',
              message:
                  'Save plants you hope to bring home, with a priority and target price.',
              actionLabel: 'Add wish',
              onAction: () => showWishlistForm(context),
            );
          }
          final items = all.where((item) {
            return switch (_filter) {
              _WishlistFilter.all => true,
              _WishlistFilter.wanted => !item.isAcquired,
              _WishlistFilter.acquired => item.isAcquired,
            };
          }).toList();
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
            children: [
              FadeSlideEntrance(
                child: WishlistBudgetCard(
                  summary: WishlistLogic.summarize(all),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  for (final f in _WishlistFilter.values)
                    ChoiceChip(
                      label: Text(switch (f) {
                        _WishlistFilter.all => 'All',
                        _WishlistFilter.wanted => 'Wanted',
                        _WishlistFilter.acquired => 'Acquired',
                      }),
                      selected: _filter == f,
                      onSelected: (_) => setState(() => _filter = f),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (items.isEmpty)
                const LeafEmptyState(
                  illustration: LeafIllustrationKind.noResults,
                  title: 'Nothing in this view',
                  message: 'Try another filter above.',
                )
              else
                for (var i = 0; i < items.length; i++)
                  FadeSlideEntrance(
                    delay: Duration(milliseconds: 40 * i),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: WishlistTile(
                        item: items[i],
                        daysOnList: WishlistLogic.daysOnList(items[i],
                            now: controller.now),
                        onToggleAcquired: () => repo.setWishlistAcquired(
                          items[i].id,
                          acquired: !items[i].isAcquired,
                        ),
                        onEdit: () =>
                            showWishlistForm(context, existing: items[i]),
                        onDelete: () async {
                          final item = items[i];
                          await repo.deleteWishlistItem(item.id);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Removed ${item.name}.'),
                              action: SnackBarAction(
                                label: 'Undo',
                                onPressed: () =>
                                    repo.restoreWishlistItem(item),
                              ),
                            ),
                          );
                        },
                        onAddAsPlant: () => Navigator.of(context).push(
                          LeafPageRoute(
                            slideFromBottom: true,
                            builder: (_) => const AddEditPlantScreen(),
                          ),
                        ),
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
