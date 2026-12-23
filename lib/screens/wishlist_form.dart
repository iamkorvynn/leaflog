import 'package:material_ui/material_ui.dart';

import '../data/wishlist_repository.dart';
import '../domain/logic/wishlist_logic.dart';
import '../domain/models/wishlist_records.dart';
import '../state/leaflog_controller.dart';
import '../widgets/phosphor_shim.dart';

/// Add/edit sheet for a wishlist item. Returns true when saved.
Future<bool?> showWishlistForm(
  BuildContext context, {
  WishlistItemRecord? existing,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _WishlistSheet(existing: existing),
  );
}

class _WishlistSheet extends StatefulWidget {
  const _WishlistSheet({this.existing});

  final WishlistItemRecord? existing;

  @override
  State<_WishlistSheet> createState() => _WishlistSheetState();
}

class _WishlistSheetState extends State<_WishlistSheet> {
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _species =
      TextEditingController(text: widget.existing?.species ?? '');
  late final _price = TextEditingController(
    text: widget.existing?.targetPriceCents == null
        ? ''
        : WishlistLogic.formatPriceCents(widget.existing!.targetPriceCents),
  );
  late final _notes =
      TextEditingController(text: widget.existing?.notes ?? '');
  late WishlistPriority _priority =
      widget.existing?.priority ?? WishlistPriority.medium;
  String? _nameError;
  String? _priceError;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _species.dispose();
    _price.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final nameError = WishlistLogic.validateName(_name.text);
    final priceError = WishlistLogic.validatePriceText(_price.text);
    if (nameError != null || priceError != null) {
      setState(() {
        _nameError = nameError;
        _priceError = priceError;
      });
      return;
    }
    setState(() => _saving = true);
    final repo = LeafLogScope.of(context).repository;
    final cents = WishlistLogic.parsePriceToCents(_price.text);
    final existing = widget.existing;
    if (existing == null) {
      await repo.addWishlistItem(
        name: _name.text,
        species: _species.text,
        priority: _priority,
        targetPriceCents: cents,
        notes: _notes.text,
      );
    } else {
      await repo.updateWishlistItem(WishlistItemRecord(
        id: existing.id,
        name: _name.text,
        species: _species.text,
        priority: _priority,
        targetPriceCents: cents,
        notes: _notes.text,
        isAcquired: existing.isAcquired,
        createdAt: existing.createdAt,
        acquiredAt: existing.acquiredAt,
      ));
    }
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 8,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.existing == null ? 'Add to wishlist' : 'Edit wishlist item',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _name,
              autofocus: widget.existing == null,
              decoration: InputDecoration(
                labelText: 'Plant name',
                errorText: _nameError,
                prefixIcon:
                    const PhosphorIcon(PhosphorIconsRegular.plant, size: 18),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _species,
              decoration: const InputDecoration(
                labelText: 'Species (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Text('Priority', style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final p in WishlistPriority.values)
                  ChoiceChip(
                    label: Text(p.label),
                    selected: _priority == p,
                    onSelected: (_) => setState(() => _priority = p),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _price,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Target price (optional)',
                hintText: '12.50',
                errorText: _priceError,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notes,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed:
                        _saving ? null : () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _saving ? null : _save,
                    child: Text(_saving ? 'Saving…' : 'Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
