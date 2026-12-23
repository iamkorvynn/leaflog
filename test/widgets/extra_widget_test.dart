import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/logic/stats_calculator.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/app_shell.dart';
import 'package:leaflog/screens/history_stats_screen.dart';
import 'package:leaflog/screens/plant_detail_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/theme/leaflog_theme.dart';
import 'package:leaflog/widgets/animated_primitives.dart';
import 'package:leaflog/widgets/leaf_illustrations.dart';
import 'package:leaflog/widgets/phosphor_shim.dart';
import 'package:leaflog/widgets/stat_tile.dart';
import 'package:leaflog/widgets/weekly_care_chart.dart';
import 'package:material_ui/material_ui.dart';

Future<({LeafLogDatabase db, LeafLogRepository repo, LeafLogController ctrl})>
    _harness(WidgetTester tester) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final now = DateTime(2026, 12, 24, 9, 0);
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

Future<void> _close(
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
  testWidgets('AnimatedCounter respects disableAnimations and formats prefix/suffix', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: LeafTheme.light(),
        home: const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: AnimatedCounter(value: 42, prefix: '~', suffix: '%'),
          ),
        ),
      ),
    );
    expect(find.text('~42%'), findsOneWidget);
  });

  testWidgets('AnimatedProgressRing clamps progress and displays child', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: LeafTheme.light(),
        home: const Scaffold(
          body: AnimatedProgressRing(
            progress: 1.5,
            child: Text('100%'),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('100%'), findsOneWidget);
  });

  testWidgets('AnimatedCheckCircle calls onTap and exposes semantics', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: LeafTheme.light(),
        home: Scaffold(
          body: AnimatedCheckCircle(
            checked: false,
            semanticLabel: 'Complete test task',
            onTap: () => tapped = true,
          ),
        ),
      ),
    );
    await tester.tap(find.bySemanticsLabel('Complete test task'));
    expect(tapped, isTrue);
  });

  testWidgets('All LeafIllustrationKind variants paint cleanly in light and dark themes', (tester) async {
    for (final brightness in [Brightness.light, Brightness.dark]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: brightness == Brightness.light ? LeafTheme.light() : LeafTheme.dark(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  for (final kind in LeafIllustrationKind.values)
                    LeafIllustration(kind: kind, size: 64),
                ],
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('StatTile renders valueText with subtitle and counter mode', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: LeafTheme.light(),
        home: const Scaffold(
          body: Column(
            children: [
              StatTile(
                icon: PhosphorIconsDuotone.drop,
                label: 'Water',
                valueText: 'Every 5d',
                subtitle: 'Tomorrow',
              ),
              StatTile(
                icon: PhosphorIconsDuotone.fire,
                label: 'Streak',
                counterValue: 7,
                counterSuffix: 'd',
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Every 5d'), findsOneWidget);
    expect(find.text('Tomorrow'), findsOneWidget);
    expect(find.text('7d'), findsOneWidget);
  });

  testWidgets('WeeklyCareChart toggles tooltip on bar tap', (tester) async {
    final buckets = [
      for (var i = 0; i < 7; i++)
        DailyCareBucket(
          date: DateTime(2026, 12, 18 + i),
          count: i == 6 ? 3 : 0,
          countsByAction: const {},
        ),
    ];
    await tester.pumpWidget(
      MaterialApp(
        theme: LeafTheme.light(),
        home: Scaffold(
          body: WeeklyCareChart(buckets: buckets),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.text('Tap a bar to inspect a day'), findsOneWidget);

    await tester.tap(find.text('3'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('24 Dec: 3 actions'), findsOneWidget);

    await tester.tap(find.text('3'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Tap a bar to inspect a day'), findsOneWidget);
  });

  testWidgets('HistoryStatsScreen shows chart, counters, and filters logs by action', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final h = await _harness(tester);
    await tester.runAsync(() async {
      final id = await h.repo.createPlant(
        const PlantDraft(
          name: 'Basil',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 3,
        ),
      );
      await h.repo.logCareAction(plantId: id, action: CareActionType.water);
      await h.repo.logCareAction(plantId: id, action: CareActionType.mist);
    });

    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const HistoryStatsScreen()),
    );
    await tester.pump(const Duration(milliseconds: 700));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Last 7 days'), findsOneWidget);
    expect(find.text('Watered Basil'), findsOneWidget);
    expect(find.text('Misted Basil'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, 'Water'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Watered Basil'), findsOneWidget);
    expect(find.text('Misted Basil'), findsNothing);

    await _close(tester, h);
  });

  testWidgets('PlantDetailScreen adds a growth note and computes trend summary', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final h = await _harness(tester);
    final id = await tester.runAsync(() async {
      final plantId = await h.repo.createPlant(
        const PlantDraft(
          name: 'Ivy',
          lightLevel: LightLevel.medium,
          waterIntervalDays: 5,
        ),
      );
      await h.repo.addGrowthNote(
        plantId: plantId,
        recordedAt: DateTime(2026, 12, 10),
        heightCm: 20,
        leafCount: 8,
      );
      return plantId;
    });

    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: PlantDetailScreen(plantId: id!)),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 300));

      await tester.scrollUntilVisible(
        find.text('Growth notes'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Add'));
      await tester.tap(find.text('Add'));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      await tester.ensureVisible(find.text('Save growth note'));
      await tester.tap(find.text('Save growth note'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Add a height, leaf count, or note.'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextField, 'Height (cm)'), '25');
      await tester.enterText(find.widgetWithText(TextField, 'Leaf count'), '11');
      await tester.tap(find.text('Save growth note'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('+5 cm'), findsOneWidget);
      expect(find.text('+3'), findsOneWidget);
    } finally {
      await _close(tester, h);
    }
  });

  testWidgets('SettingsScreen opens export, invalid import validation, and clear all dialogs', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final h = await _harness(tester);
    await tester.runAsync(() async {
      await h.repo.createPlant(
        const PlantDraft(
          name: 'Sage',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 7,
        ),
      );
    });

    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const AppShell(initialIndex: 3)),
      );
      await tester.pump(const Duration(milliseconds: 500));

      await tester.scrollUntilVisible(
        find.text('Export data as JSON'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Export data as JSON'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Export backup JSON'), findsOneWidget);
      await tester.tap(find.text('Done'));
      await tester.pump(const Duration(milliseconds: 400));

      await tester.tap(find.text('Import data from JSON'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.enterText(find.byType(TextField), '{bad');
      await tester.tap(find.text('Validate & import'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.textContaining('Invalid JSON syntax'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pump(const Duration(milliseconds: 400));

      await tester.scrollUntilVisible(
        find.text('Clear all data'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Clear all data'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Clear all plant data?'), findsOneWidget);
      await tester.tap(find.text('Clear all'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 400));

      expect(await tester.runAsync(() => h.repo.getAllPlants()), isEmpty);
    } finally {
      await _close(tester, h);
    }
  });

  testWidgets('AppShell shows Plants list view toggle and filter sheet', (tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final h = await _harness(tester);
    await tester.runAsync(() async {
      await h.repo.createPlant(
        const PlantDraft(
          name: 'Jade',
          room: 'Office',
          lightLevel: LightLevel.direct,
          waterIntervalDays: 10,
        ),
      );
    });

    await tester.pumpWidget(
      LeafLogApp(controller: h.ctrl, home: const AppShell(initialIndex: 1)),
    );
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byTooltip('List view'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byTooltip('Grid view'), findsOneWidget);

    await tester.tap(find.byTooltip('Filter & sort'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Filter & sort'), findsOneWidget);
    await tester.ensureVisible(find.text('Name (A–Z)'));
    await tester.tap(find.text('Name (A–Z)'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.ensureVisible(find.text('Done'));
    await tester.tap(find.text('Done'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.textContaining('Name (A–Z)'), findsOneWidget);

    await _close(tester, h);
  });
}
