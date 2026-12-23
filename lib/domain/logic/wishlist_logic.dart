import '../models/wishlist_records.dart';
import 'date_utils.dart';

/// Pure wishlist sorting, budget, and validation logic.
abstract final class WishlistLogic {
  /// Unacquired first (priority, then oldest), acquired last (newest first).
  static List<WishlistItemRecord> sortWishlist(
    List<WishlistItemRecord> items,
  ) {
    final list = List<WishlistItemRecord>.of(items);
    list.sort((a, b) {
      if (a.isAcquired != b.isAcquired) return a.isAcquired ? 1 : -1;
      if (!a.isAcquired) {
        final byPriority = a.priority.rank.compareTo(b.priority.rank);
        if (byPriority != 0) return byPriority;
        return a.createdAt.compareTo(b.createdAt);
      }
      final aAt = a.acquiredAt ?? a.createdAt;
      final bAt = b.acquiredAt ?? b.createdAt;
      return bAt.compareTo(aAt);
    });
    return list;
  }

  static int totalTargetBudgetCents(List<WishlistItemRecord> items) {
    var total = 0;
    for (final item in items) {
      if (!item.isAcquired && item.targetPriceCents != null) {
        total += item.targetPriceCents!;
      }
    }
    return total;
  }

  /// Formats cents as a plain amount; LeafLog does not assume a currency.
  static String formatPriceCents(int? cents) {
    if (cents == null) return 'No target price';
    final sign = cents < 0 ? '-' : '';
    final abs = cents.abs();
    final whole = abs ~/ 100;
    final fraction = (abs % 100).toString().padLeft(2, '0');
    return '$sign$whole.$fraction';
  }

  /// Parses a user-entered price like "12", "12.5", "12.50" into cents.
  static int? parsePriceToCents(String raw) {
    final value = raw.trim();
    if (value.isEmpty) return null;
    final parsed = double.tryParse(value);
    if (parsed == null || parsed < 0 || !parsed.isFinite) return null;
    return (parsed * 100).round();
  }

  static int daysOnList(WishlistItemRecord item, {required DateTime now}) {
    final end = item.acquiredAt ?? now;
    final days = LeafDateUtils.daysBetween(item.createdAt, end);
    return days < 0 ? 0 : days;
  }

  static WishlistSummary summarize(List<WishlistItemRecord> items) {
    return WishlistSummary(
      wantedCount: items.where((i) => !i.isAcquired).length,
      acquiredCount: items.where((i) => i.isAcquired).length,
      highPriorityCount: items
          .where((i) =>
              !i.isAcquired && i.priority == WishlistPriority.high)
          .length,
      targetBudgetCents: totalTargetBudgetCents(items),
    );
  }

  static String? validateName(String raw) {
    if (raw.trim().isEmpty) return 'Give the plant a name.';
    if (raw.trim().length > 80) return 'Keep the name under 80 characters.';
    return null;
  }

  static String? validatePriceText(String raw) {
    if (raw.trim().isEmpty) return null;
    if (parsePriceToCents(raw) == null) {
      return 'Enter a price like 12.50, or leave it blank.';
    }
    return null;
  }
}
