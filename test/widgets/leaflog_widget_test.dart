import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/about_licences_screen.dart';
import 'package:leaflog/screens/add_edit_plant_screen.dart';
import 'package:leaflog/screens/app_shell.dart';
import 'package:leaflog/screens/history_stats_screen.dart';
import 'package:leaflog/screens/onboarding_screen.dart';
import 'package:leaflog/screens/plant_detail_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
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
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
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
  testWidgets('Onboarding advances through 3 screens and finishes at empty Home', (tester) async {
    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const OnboardingScreen()),
      );
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Care that remembers for you'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Water, light, feed — on schedule'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Start with one plant'), findsOneWidget);

      await tester.tap(find.text('Get started'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('No plants yet'), findsOneWidget);
      expect(find.text('Add plant'), findsWidgets);
      final saved = await tester.runAsync(() => h.repo.getSettings());
      expect(saved!.onboardingCompleted, isTrue);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Onboarding Skip goes straight to empty Home', (tester) async {
    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const OnboardingScreen()),
      );
      await tester.pump(const Duration(milliseconds: 400));

      await tester.tap(find.text('Skip'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('No plants yet'), findsOneWidget);
      final saved = await tester.runAsync(() => h.repo.getSettings());
      expect(saved!.onboardingCompleted, isTrue);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Empty Home, Plants, and Today states render without demo plants', (tester) async {
    final h = await _createHarness(tester);
    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AppShell()),
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('No plants yet'), findsOneWidget);

    await tester.tap(find.text('Plants'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Your shelf is empty'), findsOneWidget);

    await tester.tap(find.text('Today'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Nothing scheduled yet'), findsOneWidget);

    await _disposeHarness(tester, h);
  });

  testWidgets('Empty HistoryStatsScreen displays empty state', (tester) async {
    final h = await _createHarness(tester);
    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const HistoryStatsScreen()),
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('No care logged yet'), findsOneWidget);
    await _disposeHarness(tester, h);
  });

  testWidgets('AddEditPlantScreen validates empty name and saves valid plant', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final h = await _createHarness(tester);
    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AddEditPlantScreen()),
    );
    await tester.pump(const Duration(milliseconds: 400));

    await tester.scrollUntilVisible(
      find.text('Save plant'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save plant'));
    await tester.pump(const Duration(milliseconds: 400));

    await tester.scrollUntilVisible(
      find.text('Give your plant a name.'),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Give your plant a name.'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Kitchen Basil');
    await tester.scrollUntilVisible(
      find.text('Save plant'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save plant'));
    await _settleDb(tester);

    final plants = await tester.runAsync(() => h.repo.getAllPlants());
    expect(plants!.length, 1);
    expect(plants.single.name, 'Kitchen Basil');

    await _disposeHarness(tester, h);
  });

  testWidgets('Home displays populated counters and Plants grid', (tester) async {
    final now = DateTime(2026, 12, 24, 9, 0);
    final h = await _createHarness(tester, now: now);

    await tester.runAsync(() async {
      await h.repo.createPlant(
        PlantDraft(
          name: 'Fern',
          species: 'Nephrolepis',
          room: 'Bath',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 3,
          lastWateredAt: DateTime(2026, 12, 20), // overdue 1d
        ),
      );
    });

    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AppShell()),
    );
    await _settleDb(tester);
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Care snapshot'), findsOneWidget);
    expect(find.text('Fern'), findsWidgets);
    expect(find.text('Overdue'), findsOneWidget);
    expect(find.text('Bath (1)'), findsOneWidget);

    await _disposeHarness(tester, h);
  });

  testWidgets('Today screen completes a due task with Undo snackbar', (tester) async {
    final now = DateTime(2026, 12, 24, 9, 0);
    final h = await _createHarness(tester, now: now);

    await tester.runAsync(() async {
      await h.repo.createPlant(
        PlantDraft(
          name: 'Mint',
          room: 'Balcony',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 3,
          lastWateredAt: DateTime(2026, 12, 21), // due today
        ),
      );
    });

    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AppShell(initialIndex: 2)),
    );
    await _settleDb(tester);
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('1 task left'), findsOneWidget);
    expect(find.text('Mint'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Mark Water complete for Mint'));
    await _settleDb(tester);
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Watered Mint'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    expect(find.text('All done for today'), findsOneWidget);

    await _disposeHarness(tester, h);
  });

  testWidgets('Plants search filters list and shows no-results empty state', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final now = DateTime(2026, 12, 24, 9, 0);
    final h = await _createHarness(tester, now: now);

    await tester.runAsync(() async {
      await h.repo.createPlant(
        const PlantDraft(
          name: 'Aloe',
          room: 'Kitchen',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 10,
        ),
      );
    });

    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AppShell(initialIndex: 1)),
    );
    await _settleDb(tester);

    expect(find.text('Aloe'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'orchid');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('No matching plants'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Clear filters'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Aloe'), findsOneWidget);

    await _disposeHarness(tester, h);
  });

  testWidgets('PlantDetailScreen logs care and displays updated history', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final now = DateTime(2026, 12, 24, 9, 0);
    final h = await _createHarness(tester, now: now);

    final id = await tester.runAsync(() => h.repo.createPlant(
          const PlantDraft(
            name: 'Pothos',
            species: 'Epipremnum aureum',
            room: 'Study',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
            targetTempC: 22,
            targetHumidityPct: 55,
          ),
        ));

    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: PlantDetailScreen(plantId: id!)),
    );
    await _settleDb(tester);

    expect(find.text('Pothos'), findsOneWidget);
    expect(find.text('22°C'), findsOneWidget);
    expect(find.text('55%'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Watered'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Watered'));
    await _settleDb(tester);

    expect(find.text('Watered Pothos'), findsOneWidget);
    expect(h.ctrl.logsForPlant(id, action: CareActionType.water).length, 1);

    await _disposeHarness(tester, h);
  });

  testWidgets('SettingsScreen switches theme, units, and reminders honestly', (tester) async {
    final h = await _createHarness(tester);
    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AppShell(initialIndex: 3)),
    );
    await tester.pump(const Duration(milliseconds: 600));

    await tester.tap(find.text('Dark'));
    await tester.pump(const Duration(milliseconds: 400));
    expect((await tester.runAsync(() => h.repo.getSettings()))!.themeMode.name, 'dark');

    await tester.tap(find.text('Imperial (in, °F)'));
    await tester.pump(const Duration(milliseconds: 400));
    expect((await tester.runAsync(() => h.repo.getSettings()))!.unitSystem.name, 'imperial');

    await tester.scrollUntilVisible(
      find.text('Reminder preference'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Reminder preference'));
    await tester.pump(const Duration(milliseconds: 400));
    expect((await tester.runAsync(() => h.repo.getSettings()))!.notificationsEnabled, isTrue);
    expect(find.textContaining('preference'), findsWidgets);

    await _disposeHarness(tester, h);
  });

  testWidgets('AboutLicencesScreen lists Fraunces, DM Sans, and Phosphor', (tester) async {
    final h = await _createHarness(tester);
    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AboutLicencesScreen()),
    );
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Fraunces typeface'), findsOneWidget);
    expect(find.text('DM Sans typeface'), findsOneWidget);
    expect(find.text('Phosphor Icons'), findsOneWidget);

    await _disposeHarness(tester, h);
  });
}
