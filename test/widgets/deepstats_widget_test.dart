import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/deepstats_screen.dart';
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
  testWidgets('DeepStatsScreen empty state', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const DeepStatsScreen()));
      await _settle(tester);
      await _settle(tester);
      expect(find.text('No statistics yet'), findsOneWidget);
    } finally {
      await _dispose(tester, h);
    }
  });

  testWidgets('DeepStatsScreen renders rooms and adherence', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.createPlant(const PlantDraft(
          name: 'Fern',
          room: 'Bath',
          species: 'Nephrolepis',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 4,
        ));
      });
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const DeepStatsScreen()));
      await _settle(tester);
      await _settle(tester);
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Care consistency'), findsOneWidget);
      expect(find.text('Weekly adherence'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Bath'),
        200,
        scrollable: find
            .descendant(
                of: find.byType(ListView), matching: find.byType(Scrollable))
            .first,
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Bath'), findsOneWidget);
    } finally {
      await _dispose(tester, h);
    }
  });
}
