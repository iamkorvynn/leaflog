import 'package:drift/drift.dart';

import '../domain/models/wishlist_records.dart';
import 'leaflog_database.dart';
import 'leaflog_repository.dart';

/// Repository extension for the plant wishlist.
extension WishlistRepositoryExtension on LeafLogRepository {
  Stream<List<WishlistItemRecord>> watchWishlistItems() {
    return (db.select(db.wishlistItems)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(_mapItem).toList());
  }

  Future<int> addWishlistItem({
    required String name,
    String? species,
    WishlistPriority priority = WishlistPriority.medium,
    int? targetPriceCents,
    String? notes,
  }) {
    return db.into(db.wishlistItems).insert(
          WishlistItemsCompanion.insert(
            name: name.trim(),
            species: Value(nullIfBlank(species)),
            priority: priority.storageKey,
            targetPriceCents: Value(targetPriceCents),
            notes: Value(nullIfBlank(notes)),
            createdAt: repositoryNow(),
          ),
        );
  }

  Future<void> updateWishlistItem(WishlistItemRecord item) {
    return (db.update(db.wishlistItems)..where((t) => t.id.equals(item.id)))
        .write(WishlistItemsCompanion(
      name: Value(item.name.trim()),
      species: Value(nullIfBlank(item.species)),
      priority: Value(item.priority.storageKey),
      targetPriceCents: Value(item.targetPriceCents),
      notes: Value(nullIfBlank(item.notes)),
    ));
  }

  Future<void> setWishlistAcquired(int id, {required bool acquired}) {
    return (db.update(db.wishlistItems)..where((t) => t.id.equals(id)))
        .write(WishlistItemsCompanion(
      isAcquired: Value(acquired),
      acquiredAt: Value(acquired ? repositoryNow() : null),
    ));
  }

  Future<void> deleteWishlistItem(int id) {
    return (db.delete(db.wishlistItems)..where((t) => t.id.equals(id))).go();
  }

  /// Restores a deleted item (undo), preserving its original id and dates.
  Future<void> restoreWishlistItem(WishlistItemRecord item) {
    return db.into(db.wishlistItems).insert(
          WishlistItemsCompanion.insert(
            id: Value(item.id),
            name: item.name,
            species: Value(item.species),
            priority: item.priority.storageKey,
            targetPriceCents: Value(item.targetPriceCents),
            notes: Value(item.notes),
            isAcquired: Value(item.isAcquired),
            createdAt: item.createdAt,
            acquiredAt: Value(item.acquiredAt),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }
}

WishlistItemRecord _mapItem(WishlistItem row) => WishlistItemRecord(
      id: row.id,
      name: row.name,
      species: row.species,
      priority:
          WishlistPriority.tryParse(row.priority) ?? WishlistPriority.medium,
      targetPriceCents: row.targetPriceCents,
      notes: row.notes,
      isAcquired: row.isAcquired,
      createdAt: row.createdAt,
      acquiredAt: row.acquiredAt,
    );
