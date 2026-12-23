import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/light_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/light_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/widgets/light_widgets.dart';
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
  testWidgets('LightScreen shows empty state when no logs exist', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const LightScreen()),
      );
      await _settleDb(tester);

      expect(find.text('Light log'), findsOneWidget);
      expect(find.text('No light logs yet'), findsOneWidget);
      expect(find.text('Log light'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('LightScreen groups logs by plant, renders bars, and supports delete undo', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        final fernId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Boston Fern',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 4,
          ),
        );
        final aloeId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Aloe Vera',
            lightLevel: LightLevel.direct,
            waterIntervalDays: 14,
          ),
        );
        await h.repo.addLightLog(
          plantId: fernId,
          recordedAt: DateTime(2026, 12, 23),
          hoursOfLight: 5.0,
          intensityLux: 1800,
          location: 'East window',
          note: 'Filtered morning sun',
        );
        await h.repo.addLightLog(
          plantId: aloeId,
          recordedAt: DateTime(2026, 12, 24),
          hoursOfLight: 8.5,
          intensityLux: 28000,
          location: 'South sill',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const LightScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(WeeklyLightBars), findsOneWidget);
      expect(find.text('Aloe Vera'), findsOneWidget);
      expect(find.text('Boston Fern'), findsOneWidget);
      expect(find.byType(LightLogTile), findsNWidgets(2));
      expect(find.text('28000 lx · Direct sun'), findsOneWidget);
      expect(find.text('Filtered morning sun'), findsOneWidget);

      final deleteButton =
          find.byIcon(PhosphorIconsRegular.trash.primary).first;
      await tester.ensureVisible(deleteButton);
      await tester.pump();
      await tester.tap(deleteButton);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(LightLogTile), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(LightLogTile), findsNWidgets(2));
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('LightScreen scoped to plantId renders AdequacyRingCard and filters logs', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      late int monsteraId;
      await tester.runAsync(() async {
        monsteraId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Monstera',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
          ),
        );
        final snakeId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Snake Plant',
            lightLevel: LightLevel.low,
            waterIntervalDays: 14,
          ),
        );
        await h.repo.addLightLog(
          plantId: monsteraId,
          recordedAt: DateTime(2026, 12, 24),
          hoursOfLight: 7.0,
          location: 'Living room corner',
        );
        await h.repo.addLightLog(
          plantId: snakeId,
          recordedAt: DateTime(2026, 12, 24),
          hoursOfLight: 3.0,
          location: 'Hallway shelf',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(
          controller: h.ctrl,
          home: LightScreen(plantId: monsteraId),
        ),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Monstera'), findsOneWidget);
      expect(find.byType(AdequacyRingCard), findsOneWidget);
      expect(find.byType(WeeklyLightBars), findsOneWidget);
      expect(find.byType(LightLogTile), findsOneWidget);
      expect(find.textContaining('Living room corner'), findsOneWidget);
      expect(find.textContaining('Hallway shelf'), findsNothing);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Log light form saves a new entry from empty state', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.createPlant(
          const PlantDraft(
            name: 'Pothos',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 7,
          ),
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const LightScreen()),
      );
      await _settleDb(tester);

      await tester.tap(find.text('Log light'));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 450));

      final sheet = find.byType(BottomSheet);
      expect(sheet, findsOneWidget);
      expect(
        find.descendant(of: sheet, matching: find.text('Log light exposure')),
        findsOneWidget,
      );

      await tester.enterText(
        find.descendant(
          of: sheet,
          matching: find.widgetWithText(TextField, 'Intensity in lux (optional)'),
        ),
        '1500',
      );
      await tester.enterText(
        find.descendant(
          of: sheet,
          matching: find.widgetWithText(TextField, 'Location (optional)'),
        ),
        'Kitchen window',
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        find.descendant(of: sheet, matching: find.text('Medium')),
        findsOneWidget,
      );

      final saveButton = find.descendant(
        of: sheet,
        matching: find.text('Save light log'),
      );
      await tester.ensureVisible(saveButton);
      await tester.pump();
      await tester.tap(saveButton);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(LightLogTile), findsOneWidget);
      expect(find.text('1500 lx · Medium'), findsOneWidget);
      expect(find.textContaining('Kitchen window'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });
}
