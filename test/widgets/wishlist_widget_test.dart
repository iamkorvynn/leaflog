import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/wishlist_repository.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/wishlist_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:material_ui/material_ui.dart';

Future<({LeafLogDatabase db, LeafLogRepository repo, LeafLogController ctrl})>
    _harness(WidgetTester tester) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final now = DateTime(2026, 12, 24, 9);
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  late LeafLogController ctrl;
  await tester.runAsync(() async {
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => now);
    ctrl = LeafLogController(repo, clock: () => now);
    await ctrl.initialized;
  });
  return (db: db, repo: repo, ctrl: ctrl);
}

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)));
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _dispose(
  WidgetTester tester,
  ({LeafLogDatabase db, LeafLogRepository repo, LeafLogController ctrl}) h,
) async {
  h.ctrl.dispose();
  await tester.pump(const Duration(milliseconds: 10));
  await tester.runAsync(() async {
    await h.db.close().timeout(const Duration(seconds: 2), onTimeout: () {});
  });
}

void _viewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.625;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('WishlistScreen empty state', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const WishlistScreen()));
      await _settle(tester);
      expect(find.text('Your wishlist is empty'), findsOneWidget);
    } finally {
      await _dispose(tester, h);
    }
  });

  testWidgets('adds a wish through the form and shows budget', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const WishlistScreen()));
      await _settle(tester);
      await tester.tap(find.widgetWithText(FloatingActionButton, 'Add wish'));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.enterText(find.byType(TextField).first, 'Monstera');
      await tester.enterText(find.byType(TextField).at(2), '25.00');
      await tester.tap(find.descendant(
        of: find.byType(BottomSheet),
        matching: find.widgetWithText(FilledButton, 'Save'),
      ));
      await _settle(tester);
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Monstera'), findsOneWidget);
      expect(find.text('25.00'), findsWidgets);
      final items =
          await tester.runAsync(() => h.repo.watchWishlistItems().first);
      expect(items!.single.targetPriceCents, 2500);
    } finally {
      await _dispose(tester, h);
    }
  });

  testWidgets('marking acquired reveals Add as plant', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.runAsync(() => h.repo.addWishlistItem(name: 'Fern'));
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const WishlistScreen()));
      await _settle(tester);
      expect(find.text('Fern'), findsOneWidget);
      await tester.tap(find.byTooltip('Mark as acquired'));
      await _settle(tester);
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Add as plant'), findsOneWidget);
    } finally {
      await _dispose(tester, h);
    }
  });
}
