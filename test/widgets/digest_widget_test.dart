import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/digest_screen.dart';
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
  testWidgets('DigestScreen shows empty digest and settings', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const DigestScreen()));
      await _settle(tester);
      expect(find.text('Nothing due'), findsOneWidget);
      expect(find.textContaining('preference-only'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Quiet hours'), 200, scrollable: find.descendant(of: find.byType(ListView), matching: find.byType(Scrollable)).first);
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Daily digest'), findsOneWidget);
    } finally {
      await _dispose(tester, h);
    }
  });

  testWidgets('toggling quiet hours persists preference', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const DigestScreen()));
      await _settle(tester);
      await tester.scrollUntilVisible(find.text('Quiet hours'), 200, scrollable: find.descendant(of: find.byType(ListView), matching: find.byType(Scrollable)).first);
      await tester.pump(const Duration(milliseconds: 400));
      final tile = find.ancestor(
        of: find.text('Quiet hours'),
        matching: find.byType(SwitchListTile),
      );
      await tester.tap(find.descendant(of: tile, matching: find.byType(Switch)));
      await _settle(tester);
      final prefs = await tester.runAsync(() => h.repo.getSettings());
      expect(prefs!.quietHoursEnabled, isTrue);
    } finally {
      await _dispose(tester, h);
    }
  });
}
