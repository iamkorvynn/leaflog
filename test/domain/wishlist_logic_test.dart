import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/domain/logic/wishlist_logic.dart';
import 'package:leaflog/domain/models/wishlist_records.dart';

WishlistItemRecord _item(
  int id,
  String name, {
  WishlistPriority priority = WishlistPriority.medium,
  int? cents,
  bool acquired = false,
  DateTime? created,
  DateTime? acquiredAt,
}) =>
    WishlistItemRecord(
      id: id,
      name: name,
      priority: priority,
      targetPriceCents: cents,
      isAcquired: acquired,
      createdAt: created ?? DateTime(2026, 12, id),
      acquiredAt: acquiredAt,
    );

void main() {
  test('priority parse and rank', () {
    expect(WishlistPriority.tryParse('high'), WishlistPriority.high);
    expect(WishlistPriority.tryParse('nope'), isNull);
    expect(WishlistPriority.high.rank, lessThan(WishlistPriority.low.rank));
  });

  test('sortWishlist puts wanted by priority/age, acquired last', () {
    final sorted = WishlistLogic.sortWishlist([
      _item(1, 'Low old', priority: WishlistPriority.low),
      _item(2, 'Acquired', acquired: true, acquiredAt: DateTime(2026, 12, 20)),
      _item(3, 'High', priority: WishlistPriority.high),
      _item(4, 'Medium', priority: WishlistPriority.medium),
    ]);
    expect(sorted.map((i) => i.name),
        ['High', 'Medium', 'Low old', 'Acquired']);
  });

  test('budget sums only unacquired priced items', () {
    expect(
      WishlistLogic.totalTargetBudgetCents([
        _item(1, 'A', cents: 1250),
        _item(2, 'B', cents: 500, acquired: true),
        _item(3, 'C'),
      ]),
      1250,
    );
  });

  test('format and parse price round-trip', () {
    expect(WishlistLogic.formatPriceCents(1250), '12.50');
    expect(WishlistLogic.formatPriceCents(5), '0.05');
    expect(WishlistLogic.formatPriceCents(null), 'No target price');
    expect(WishlistLogic.parsePriceToCents('12.5'), 1250);
    expect(WishlistLogic.parsePriceToCents(''), isNull);
    expect(WishlistLogic.parsePriceToCents('-3'), isNull);
    expect(WishlistLogic.parsePriceToCents('abc'), isNull);
  });

  test('daysOnList stops at acquisition and clamps future', () {
    final item = _item(1, 'A',
        created: DateTime(2026, 12, 1),
        acquired: true,
        acquiredAt: DateTime(2026, 12, 11));
    expect(WishlistLogic.daysOnList(item, now: DateTime(2026, 12, 24)), 10);
    final future = _item(2, 'B', created: DateTime(2027, 1, 1));
    expect(WishlistLogic.daysOnList(future, now: DateTime(2026, 12, 24)), 0);
  });

  test('summarize counts wanted, acquired, high priority, budget', () {
    final s = WishlistLogic.summarize([
      _item(1, 'A', priority: WishlistPriority.high, cents: 100),
      _item(2, 'B', acquired: true),
      _item(3, 'C'),
    ]);
    expect(s.wantedCount, 2);
    expect(s.acquiredCount, 1);
    expect(s.highPriorityCount, 1);
    expect(s.targetBudgetCents, 100);
  });

  test('validation', () {
    expect(WishlistLogic.validateName(' '), isNotNull);
    expect(WishlistLogic.validateName('Fern'), isNull);
    expect(WishlistLogic.validatePriceText(''), isNull);
    expect(WishlistLogic.validatePriceText('x'), isNotNull);
    expect(WishlistLogic.validatePriceText('9.99'), isNull);
  });
}
