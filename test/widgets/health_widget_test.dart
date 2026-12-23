import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/health_repository.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/health_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/widgets/health_widgets.dart';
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
  testWidgets('HealthScreen shows empty state when no snapshots exist', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const HealthScreen()),
      );
      await _settleDb(tester);

      expect(find.text('Health history'), findsOneWidget);
      expect(find.text('No health snapshots yet'), findsOneWidget);
      expect(find.text('Record snapshot'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('HealthScreen renders summary, sparkline, and supports delete with undo', (tester) async {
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
          ),
        );
        await h.repo.addHealthSnapshot(
          plantId: plantId,
          recordedAt: DateTime(2026, 12, 10),
          scorePercent: 72,
          note: 'Steady leaves',
        );
        await h.repo.addHealthSnapshot(
          plantId: plantId,
          recordedAt: DateTime(2026, 12, 22),
          scorePercent: 90,
          note: 'New leaf unfurled',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const HealthScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(HealthSparkline), findsOneWidget);
      expect(find.byType(HealthSnapshotTile), findsNWidgets(2));
      expect(find.text('Thriving'), findsWidgets);
      expect(find.text('+18 pts'), findsOneWidget);
      expect(find.text('New leaf unfurled'), findsOneWidget);

      await tester.tap(find.byIcon(PhosphorIconsRegular.trash.primary).first);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(HealthSnapshotTile), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(HealthSnapshotTile), findsNWidgets(2));
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('HealthScreen filters snapshots when plantId is supplied', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      late int fernId;
      await tester.runAsync(() async {
        fernId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Boston Fern',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 4,
          ),
        );
        final cactusId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Desert Cactus',
            lightLevel: LightLevel.direct,
            waterIntervalDays: 14,
          ),
        );
        await h.repo.addHealthSnapshot(
          plantId: fernId,
          recordedAt: DateTime(2026, 12, 21),
          scorePercent: 78,
          note: 'Fern frond check',
        );
        await h.repo.addHealthSnapshot(
          plantId: cactusId,
          recordedAt: DateTime(2026, 12, 22),
          scorePercent: 95,
          note: 'Cactus looking firm',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(
          controller: h.ctrl,
          home: HealthScreen(plantId: fernId),
        ),
      );
      await _settleDb(tester);

      expect(find.text('Boston Fern'), findsOneWidget);
      expect(find.text('Fern frond check'), findsOneWidget);
      expect(find.text('Cactus looking firm'), findsNothing);
      expect(find.byType(HealthSnapshotTile), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Record snapshot form allows using computed score and saving', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      late int plantId;
      await tester.runAsync(() async {
        plantId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Rubber Plant',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
          ),
        );
      });

      await tester.pumpWidget(
        LeafLogApp(
          controller: h.ctrl,
          home: HealthScreen(plantId: plantId),
        ),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      await tester.tap(find.text('Record snapshot'));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 450));

      expect(find.text('Use current computed score (100%)'), findsOneWidget);
      await tester.ensureVisible(
        find.text('Use current computed score (100%)'),
      );
      await tester.tap(find.text('Use current computed score (100%)'));
      await tester.pump(const Duration(milliseconds: 250));

      await tester.ensureVisible(find.text('Save snapshot'));
      await tester.tap(find.text('Save snapshot'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(HealthSnapshotTile), findsOneWidget);
      expect(find.text('Thriving'), findsWidgets);
    } finally {
      await _disposeHarness(tester, h);
    }
  });
}
