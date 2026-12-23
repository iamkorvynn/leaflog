import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/propagation_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/propagation_records.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/propagation_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/widgets/phosphor_shim.dart';
import 'package:leaflog/widgets/propagation_widgets.dart';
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
  testWidgets('PropagationScreen shows empty state when no records exist',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const PropagationScreen()),
      );
      await _settleDb(tester);

      expect(find.text('Propagation'), findsOneWidget);
      expect(find.text('No propagations yet'), findsOneWidget);
      expect(find.text('Add propagation'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('PropagationScreen renders summary, filters, and delete with undo',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        final monsteraId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Monstera',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
          ),
        );
        await h.repo.addPropagation(
          parentPlantId: monsteraId,
          method: PropagationMethod.water,
          startedAt: DateTime(2026, 12, 18),
          status: PropagationStatus.started,
          note: 'Top node cutting',
        );
        await h.repo.addPropagation(
          method: PropagationMethod.division,
          startedAt: DateTime(2026, 12, 5),
          status: PropagationStatus.rooted,
          rootedAt: DateTime(2026, 12, 15),
          note: 'Strong white roots',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const PropagationScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Success rate'), findsOneWidget);
      expect(find.byType(PropagationTile), findsNWidgets(2));
      expect(find.text('Monstera'), findsOneWidget);
      expect(find.text('Top node cutting'), findsOneWidget);
      expect(find.text('Strong white roots'), findsOneWidget);

      await tester.ensureVisible(find.text('Rooted (1)'));
      await tester.tap(find.text('Rooted (1)'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(PropagationTile), findsOneWidget);
      expect(find.text('Strong white roots'), findsOneWidget);

      await tester.ensureVisible(find.text('All (2)'));
      await tester.tap(find.text('All (2)'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(PropagationTile), findsNWidgets(2));

      await tester.ensureVisible(
        find.byIcon(PhosphorIconsRegular.trash.primary).first,
      );
      await tester.tap(find.byIcon(PhosphorIconsRegular.trash.primary).first);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PropagationTile), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PropagationTile), findsNWidgets(2));
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('PropagationScreen filters by plantId when scoped',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      late int pothosId;
      await tester.runAsync(() async {
        pothosId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Golden Pothos',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 7,
          ),
        );
        final fernId = await h.repo.createPlant(
          const PlantDraft(
            name: 'Boston Fern',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 4,
          ),
        );
        await h.repo.addPropagation(
          parentPlantId: pothosId,
          method: PropagationMethod.water,
          startedAt: DateTime(2026, 12, 19),
          note: 'Pothos jar cutting',
        );
        await h.repo.addPropagation(
          parentPlantId: fernId,
          method: PropagationMethod.division,
          startedAt: DateTime(2026, 12, 20),
          note: 'Fern rhizome split',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(
          controller: h.ctrl,
          home: PropagationScreen(plantId: pothosId),
        ),
      );
      await _settleDb(tester);

      expect(find.byType(PropagationTile), findsOneWidget);
      expect(find.text('Pothos jar cutting'), findsOneWidget);
      expect(find.text('Fern rhizome split'), findsNothing);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Detail sheet displays stepper and advances status live',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.addPropagation(
          method: PropagationMethod.stemCutting,
          startedAt: DateTime(2026, 12, 20),
          status: PropagationStatus.started,
          note: 'Fresh stem node',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const PropagationScreen()),
      );
      await _settleDb(tester);

      await tester.ensureVisible(find.byType(PropagationTile).first);
      await tester.tap(find.byType(PropagationTile).first);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));

      final sheet = find.byType(BottomSheet);
      expect(
        find.descendant(of: sheet, matching: find.byType(PropagationStatusStepper)),
        findsOneWidget,
      );
      final advanceBtn = find.descendant(
        of: sheet,
        matching: find.text('Mark as rooting'),
      );
      expect(advanceBtn, findsOneWidget);
      await tester.ensureVisible(advanceBtn);
      await tester.tap(advanceBtn);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(
        find.descendant(of: sheet, matching: find.text('Mark as rooted')),
        findsOneWidget,
      );
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Add propagation form saves standalone propagation without parent',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const PropagationScreen()),
      );
      await _settleDb(tester);

      await tester.tap(find.text('Add propagation'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));

      final sheet = find.byType(BottomSheet);
      final methodChip = find.descendant(
        of: sheet,
        matching: find.text('Leaf cutting'),
      );
      await tester.ensureVisible(methodChip);
      await tester.tap(methodChip);
      await tester.pump(const Duration(milliseconds: 250));

      final saveBtn = find.descendant(
        of: sheet,
        matching: find.text('Save propagation'),
      );
      await tester.ensureVisible(saveBtn);
      await tester.tap(saveBtn);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PropagationTile), findsOneWidget);
      expect(find.text('Leaf cutting'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });
}
