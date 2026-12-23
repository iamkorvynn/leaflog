import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/tags_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/tags_screen.dart';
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
  testWidgets('TagsScreen empty state with no plants', (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const TagsScreen()));
      await _settle(tester);
      expect(find.text('No plants to tag yet'), findsOneWidget);
    } finally {
      await _dispose(tester, h);
    }
  });

  testWidgets('selecting plants shows bulk actions and tags them',
      (tester) async {
    _viewport(tester);
    final h = await _harness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.createPlant(const PlantDraft(
          name: 'Fern',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 7,
        ));
        await h.repo.createPlant(const PlantDraft(
          name: 'Ivy',
          lightLevel: LightLevel.low,
          waterIntervalDays: 10,
        ));
      });
      await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const TagsScreen()));
      await _settle(tester);
      expect(find.text('Fern'), findsOneWidget);
      expect(find.text('No tags yet. Select plants below and choose Add tag.'),
          findsOneWidget);

      await tester.tap(find.text('Select all'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('2 selected'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 400));
      final addTagButton = find.widgetWithText(FilledButton, 'Add tag');
      await tester.ensureVisible(addTagButton);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(addTagButton);
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.enterText(
          find.byType(TextField).last, 'Balcony');
      await tester.tap(find.descendant(
        of: find.byType(BottomSheet),
        matching: find.widgetWithText(FilledButton, 'Add tag'),
      ));
      await _settle(tester);
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Tagged 2 plants.'), findsOneWidget);
      final tags = await tester.runAsync(() => h.repo.watchPlantTags().first);
      expect(tags!.map((t) => t.tag).toSet(), {'balcony'});
    } finally {
      await _dispose(tester, h);
    }
  });
}
