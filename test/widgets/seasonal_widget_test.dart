import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/seasonal_form.dart';
import 'package:leaflog/screens/seasonal_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/widgets/phosphor_shim.dart';
import 'package:leaflog/widgets/seasonal_widgets.dart';
import 'package:material_ui/material_ui.dart';

Future<({LeafLogDatabase db, LeafLogRepository repo, LeafLogController ctrl})>
_createHarness(WidgetTester tester, {DateTime? now}) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final clockNow = now ?? DateTime(2026, 12, 26, 9, 0);
  late LeafLogDatabase db;
  late LeafLogRepository repo;
  late LeafLogController ctrl;
  await tester.runAsync(() async {
    db = LeafLogDatabase.inMemory();
    repo = LeafLogRepository(db, clock: () => clockNow);
    ctrl = LeafLogController(repo, clock: () => clockNow);
    await ctrl.initialized;
  });
  return (db: db, repo: repo, ctrl: ctrl);
}

Future<void> _settleDb(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _disposeHarness(
  WidgetTester tester,
  ({LeafLogDatabase db, LeafLogRepository repo, LeafLogController ctrl}) h,
) async {
  h.ctrl.dispose();
  await tester.pump(const Duration(milliseconds: 10));
  await tester.runAsync(() async {
    await h.db.close().timeout(const Duration(seconds: 2), onTimeout: () {});
  });
}

void main() {
  testWidgets('SeasonalScreen renders empty state when no plants exist', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const SeasonalScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Seasonal calendar'), findsOneWidget);
      expect(find.byType(SeasonHeaderCard), findsOneWidget);
      expect(find.text('Winter'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Add plant'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('No plants yet'), findsOneWidget);
      expect(find.text('Add plant'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets(
    'SeasonalScreen renders tasks grouped by month and hemisphere toggle persists',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final h = await _createHarness(tester);
      try {
        await tester.runAsync(() async {
          await h.repo.createPlant(
            PlantDraft(
              name: 'Monstera',
              lightLevel: LightLevel.brightIndirect,
              waterIntervalDays: 4,
              fertilizeIntervalDays: 20,
              lastWateredAt: DateTime(2026, 12, 26),
              lastFertilizedAt: DateTime(2026, 12, 26),
            ),
          );
        });

        await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const SeasonalScreen()),
        );
        await _settleDb(tester);
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.byType(MonthSectionHeader), findsNWidgets(2));
        expect(find.text('December 2026'), findsOneWidget);
        expect(find.text('January 2027'), findsOneWidget);
        expect(find.byType(SeasonalTaskTile), findsNWidgets(2));
        expect(find.text('Monstera'), findsNWidgets(2));

        await tester.tap(find.text('Southern'));
        await _settleDb(tester);
        await tester.pump(const Duration(milliseconds: 400));

        expect(h.ctrl.preferences.hemisphere, 'southern');
        expect(find.text('Summer'), findsOneWidget);
      } finally {
        await _disposeHarness(tester, h);
      }
    },
  );

  testWidgets(
    'SeasonalScreen info button opens SeasonGuideSheet with all four seasons',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final h = await _createHarness(tester);
      try {
        await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const SeasonalScreen()),
        );
        await _settleDb(tester);
        await tester.pump(const Duration(milliseconds: 400));

        await tester.tap(find.byIcon(PhosphorIconsRegular.info.primary));
        await tester.pump(const Duration(milliseconds: 450));
        await tester.pump(const Duration(milliseconds: 450));

        final guide = find.byType(SeasonGuideSheet);
        final guideScroll = find.descendant(
          of: guide,
          matching: find.byType(Scrollable),
        );
        expect(find.text('Seasonal care guide'), findsOneWidget);
        expect(
          find.descendant(of: guide, matching: find.text('Spring')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: guide, matching: find.text('Summer')),
          findsOneWidget,
        );

        await tester.scrollUntilVisible(
          find.descendant(of: guide, matching: find.text('Autumn')),
          250,
          scrollable: guideScroll,
        );
        expect(
          find.descendant(of: guide, matching: find.text('Autumn')),
          findsOneWidget,
        );

        await tester.scrollUntilVisible(
          find.descendant(of: guide, matching: find.text('Winter')),
          250,
          scrollable: guideScroll,
        );
        expect(
          find.descendant(of: guide, matching: find.text('Winter')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: guide, matching: find.text('Now')),
          findsOneWidget,
        );
      } finally {
        await _disposeHarness(tester, h);
      }
    },
  );

  testWidgets(
    'SeasonalScreen shows no upcoming tasks state when only archived plant exists',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final h = await _createHarness(tester);
      try {
        await tester.runAsync(() async {
          await h.repo.createPlant(
            PlantDraft(
              name: 'Stored Fern',
              lightLevel: LightLevel.low,
              waterIntervalDays: 7,
              lastWateredAt: DateTime(2026, 12, 26),
              isArchived: true,
            ),
          );
        });

        await tester.pumpWidget(
          LeafLogApp(controller: h.ctrl, home: const SeasonalScreen()),
        );
        await _settleDb(tester);
        await tester.pump(const Duration(milliseconds: 400));

        expect(find.text('No upcoming tasks'), findsOneWidget);
        expect(find.byType(SeasonalTaskTile), findsNothing);
      } finally {
        await _disposeHarness(tester, h);
      }
    },
  );

  testWidgets('SeasonalScreen scopes tasks to plantId when provided', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      late int pothosId;
      await tester.runAsync(() async {
        pothosId = await h.repo.createPlant(
          PlantDraft(
            name: 'Pothos',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 5,
            lastWateredAt: DateTime(2026, 12, 26),
          ),
        );
        await h.repo.createPlant(
          PlantDraft(
            name: 'Cactus',
            lightLevel: LightLevel.direct,
            waterIntervalDays: 14,
            lastWateredAt: DateTime(2026, 12, 26),
          ),
        );
      });

      await tester.pumpWidget(
        LeafLogApp(
          controller: h.ctrl,
          home: SeasonalScreen(plantId: pothosId),
        ),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 450));

      expect(find.byType(SeasonalTaskTile), findsOneWidget);
      expect(find.text('Pothos'), findsWidgets);
      expect(find.text('Cactus'), findsNothing);
    } finally {
      await _disposeHarness(tester, h);
    }
  });
}
