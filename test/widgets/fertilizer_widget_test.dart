import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/fertilizer_repository.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/fertilizer_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/widgets/fertilizer_widgets.dart';
import 'package:leaflog/widgets/phosphor_shim.dart';
import 'package:material_ui/material_ui.dart';

Future<({LeafLogDatabase db, LeafLogRepository repo, LeafLogController ctrl})>
    _createHarness(WidgetTester tester, {DateTime? now}) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final clockNow = now ?? DateTime(2026, 12, 24, 9, 0);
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
  testWidgets('FertilizerScreen shows calculator and empty state with no logs', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const FertilizerScreen()),
      );
      await _settleDb(tester);

      expect(find.text('Fertilizer calculator'), findsOneWidget);
      expect(find.byType(MixCalculatorCard), findsOneWidget);
      expect(find.text('Log this mix'), findsOneWidget);
      expect(find.text('No feedings logged yet'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('FertilizerScreen renders logs, NutrientBar, and supports delete with undo', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        final plantId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Monstera',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
            fertilizeIntervalDays: 14,
          ),
        );
        await h.repo.addFertilizerLog(
          plantId: plantId,
          appliedAt: DateTime(2026, 12, 20),
          productName: 'Foliage Feed',
          concentrationMlPerL: 2.5,
          volumeMl: 1000,
          nitrogenPct: 10,
          phosphorusPct: 5,
          potassiumPct: 5,
          note: 'Moistened soil first',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const FertilizerScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.byType(FertilizerLogTile),
        200,
        scrollable: scrollable,
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(FertilizerLogTile), findsOneWidget);
      expect(find.byType(NutrientBar), findsWidgets);
      expect(find.text('Foliage Feed'), findsOneWidget);
      expect(find.text('NPK 10-5-5'), findsOneWidget);
      expect(find.text('Moistened soil first'), findsOneWidget);

      final deleteButton =
          find.byIcon(PhosphorIconsRegular.trash.primary).first;
      await tester.ensureVisible(deleteButton);
      await tester.pump();
      await tester.tap(deleteButton);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(FertilizerLogTile), findsNothing);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      await tester.scrollUntilVisible(
        find.byType(FertilizerLogTile),
        200,
        scrollable: scrollable,
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(FertilizerLogTile), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Log this mix prefills form and saves a new fertilizer log', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // December in northern hemisphere defaults to Quarter (0.25x):
    // 5 mL/L * 0.25 = 1.25 mL/L, 1 L = 1000 mL.
    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.createPlant(
          const PlantDraft(
            name: 'Philodendron',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
          ),
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const FertilizerScreen()),
      );
      await _settleDb(tester);

      final logThisMix = find.text('Log this mix');
      await tester.ensureVisible(logThisMix);
      await tester.pump();
      await tester.tap(logThisMix);
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 450));

      final sheet = find.byType(BottomSheet);
      expect(sheet, findsOneWidget);
      expect(
        find.descendant(of: sheet, matching: find.text('Log feeding')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: sheet, matching: find.text('1.25')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: sheet, matching: find.text('1000')),
        findsOneWidget,
      );

      await tester.enterText(
        find.descendant(
          of: sheet,
          matching: find.widgetWithText(TextField, 'Product name'),
        ),
        'Organic Fish Emulsion',
      );
      final saveButton = find.descendant(
        of: sheet,
        matching: find.text('Save feeding'),
      );
      await tester.ensureVisible(saveButton);
      await tester.pump();
      await tester.tap(saveButton);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      await tester.scrollUntilVisible(
        find.byType(FertilizerLogTile),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(FertilizerLogTile), findsOneWidget);
      expect(find.text('Organic Fish Emulsion'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('FertilizerScreen filters logs when plantId is supplied', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      late int orchidId;
      await tester.runAsync(() async {
        orchidId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Orchid',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
            fertilizeIntervalDays: 14,
          ),
        );
        final fernId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Maidenhair Fern',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 3,
          ),
        );
        await h.repo.addFertilizerLog(
          plantId: orchidId,
          appliedAt: DateTime(2026, 12, 1), // 23 days ago -> overdue for 14d interval
          productName: 'Orchid Bloom',
          concentrationMlPerL: 2,
          volumeMl: 500,
        );
        await h.repo.addFertilizerLog(
          plantId: fernId,
          appliedAt: DateTime(2026, 12, 22),
          productName: 'Fern Mist Food',
          concentrationMlPerL: 1,
          volumeMl: 400,
        );
      });

      await tester.pumpWidget(
        LeafLogApp(
          controller: h.ctrl,
          home: FertilizerScreen(plantId: orchidId),
        ),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Orchid'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Orchid Bloom'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Orchid Bloom'), findsOneWidget);
      expect(find.text('Fern Mist Food'), findsNothing);
      expect(find.text('Overdue'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });
}
