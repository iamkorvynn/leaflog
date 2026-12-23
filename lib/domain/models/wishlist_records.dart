/// How strongly the user wants a wishlist plant.
enum WishlistPriority {
  low,
  medium,
  high;

  String get storageKey => name;
  String get label => switch (this) {
        WishlistPriority.low => 'Low',
        WishlistPriority.medium => 'Medium',
        WishlistPriority.high => 'High',
      };
  int get rank => switch (this) {
        WishlistPriority.high => 0,
        WishlistPriority.medium => 1,
        WishlistPriority.low => 2,
      };

  static WishlistPriority? tryParse(String? raw) {
    for (final v in values) {
      if (v.name == raw?.trim().toLowerCase()) return v;
    }
    return null;
  }
}

/// A plant the user hopes to acquire.
class WishlistItemRecord {
  const WishlistItemRecord({
    required this.id,
    required this.name,
    this.species,
    required this.priority,
    this.targetPriceCents,
    this.notes,
    required this.isAcquired,
    required this.createdAt,
    this.acquiredAt,
  });

  final int id;
  final String name;
  final String? species;
  final WishlistPriority priority;
  final int? targetPriceCents;
  final String? notes;
  final bool isAcquired;
  final DateTime createdAt;
  final DateTime? acquiredAt;
}

/// Counts and budget across the wishlist.
class WishlistSummary {
  const WishlistSummary({
    required this.wantedCount,
    required this.acquiredCount,
    required this.highPriorityCount,
    required this.targetBudgetCents,
  });

  final int wantedCount;
  final int acquiredCount;
  final int highPriorityCount;
  final int targetBudgetCents;
}
