import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/wishlist_repository.dart';
import 'package:leaflog/domain/models/wishlist_records.dart';

void main() {
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  final now = DateTime(2026, 12, 24, 9);

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => now);
  });
  tearDown(() => db.close());

  test('starts empty', () async {
    expect(await repo.watchWishlistItems().first, isEmpty);
  });

  test('add trims fields and stamps clock', () async {
    await repo.addWishlistItem(
      name: '  Monstera ',
      species: ' ',
      priority: WishlistPriority.high,
      targetPriceCents: 2500,
    );
    final item = (await repo.watchWishlistItems().first).single;
    expect(item.name, 'Monstera');
    expect(item.species, isNull);
    expect(item.priority, WishlistPriority.high);
    expect(item.createdAt, now);
    expect(item.isAcquired, isFalse);
  });

  test('acquire and un-acquire manage acquiredAt', () async {
    final id = await repo.addWishlistItem(name: 'Fern');
    await repo.setWishlistAcquired(id, acquired: true);
    var item = (await repo.watchWishlistItems().first).single;
    expect(item.isAcquired, isTrue);
    expect(item.acquiredAt, now);
    await repo.setWishlistAcquired(id, acquired: false);
    item = (await repo.watchWishlistItems().first).single;
    expect(item.acquiredAt, isNull);
  });

  test('update edits fields', () async {
    final id = await repo.addWishlistItem(name: 'Fern');
    final item = (await repo.watchWishlistItems().first).single;
    await repo.updateWishlistItem(WishlistItemRecord(
      id: id,
      name: 'Boston fern',
      priority: WishlistPriority.low,
      targetPriceCents: 999,
      isAcquired: item.isAcquired,
      createdAt: item.createdAt,
    ));
    final updated = (await repo.watchWishlistItems().first).single;
    expect(updated.name, 'Boston fern');
    expect(updated.targetPriceCents, 999);
  });

  test('delete and restore round-trip', () async {
    await repo.addWishlistItem(name: 'Fern', notes: 'shady corner');
    final item = (await repo.watchWishlistItems().first).single;
    await repo.deleteWishlistItem(item.id);
    expect(await repo.watchWishlistItems().first, isEmpty);
    await repo.restoreWishlistItem(item);
    final restored = (await repo.watchWishlistItems().first).single;
    expect(restored.id, item.id);
    expect(restored.notes, 'shady corner');
  });

  test('clearAllData empties wishlist', () async {
    await repo.addWishlistItem(name: 'Fern');
    await repo.clearAllData();
    expect(await repo.watchWishlistItems().first, isEmpty);
  });
}
