import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/pest_repository.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/pest_records.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/pest_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/widgets/pest_widgets.dart';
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
  testWidgets('PestScreen shows empty state when no incidents exist', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const PestScreen()),
      );
      await _settleDb(tester);

      expect(find.text('Pests & disease'), findsOneWidget);
      expect(find.text('No incidents logged yet'), findsOneWidget);
      expect(find.text('Log incident'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('PestScreen filters incidents and supports delete with undo', (tester) async {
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
        await h.repo.addPestIncident(
          plantId: plantId,
          detectedAt: DateTime(2026, 12, 18),
          pestName: 'Spider mites',
          severity: PestSeverity.high,
          status: PestStatus.active,
          note: 'Fine webbing on undersides',
        );
        await h.repo.addPestIncident(
          plantId: plantId,
          detectedAt: DateTime(2026, 12, 1),
          pestName: 'Fungus gnats',
          severity: PestSeverity.low,
          status: PestStatus.resolved,
          resolvedAt: DateTime(2026, 12, 11),
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const PestScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PestIncidentTile), findsNWidgets(2));
      expect(find.text('Spider mites'), findsOneWidget);
      expect(find.text('Fungus gnats'), findsOneWidget);

      await tester.tap(find.text('Open (1)'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Spider mites'), findsOneWidget);
      expect(find.text('Fungus gnats'), findsNothing);

      await tester.tap(find.text('Resolved (1)'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Fungus gnats'), findsOneWidget);
      expect(find.text('Spider mites'), findsNothing);

      await tester.tap(find.text('All (2)'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(PestIncidentTile), findsNWidgets(2));

      await tester.tap(find.byIcon(PhosphorIconsRegular.trash.primary).first);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PestIncidentTile), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PestIncidentTile), findsNWidgets(2));
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Incident detail sheet adds treatment and updates status', (tester) async {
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
            name: 'Calathea',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 5,
          ),
        );
        await h.repo.addPestIncident(
          plantId: plantId,
          detectedAt: DateTime(2026, 12, 20),
          pestName: 'Mealybugs',
          severity: PestSeverity.moderate,
          status: PestStatus.active,
        );
      });

      await tester.pumpWidget(
        LeafLogApp(
          controller: h.ctrl,
          home: PestScreen(plantId: plantId),
        ),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      await tester.ensureVisible(find.text('Mealybugs'));
      await tester.tap(find.text('Mealybugs'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));

      final sheet = find.byType(BottomSheet);
      expect(sheet, findsOneWidget);
      expect(
        find.descendant(of: sheet, matching: find.text('Treatments')),
        findsOneWidget,
      );

      final addTreatmentBtn = find.descendant(
        of: sheet,
        matching: find.text('Add treatment'),
      );
      await tester.ensureVisible(addTreatmentBtn);
      await tester.tap(addTreatmentBtn);
      await tester.pump(const Duration(milliseconds: 300));

      final treatmentField = find.descendant(
        of: sheet,
        matching: find.byType(TextFormField),
      );
      await tester.ensureVisible(treatmentField);
      await tester.enterText(treatmentField, 'Rubbing alcohol swab');

      final saveTreatmentBtn = find.descendant(
        of: sheet,
        matching: find.text('Save treatment'),
      );
      await tester.ensureVisible(saveTreatmentBtn);
      await tester.tap(saveTreatmentBtn);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(
        find.descendant(
          of: sheet,
          matching: find.text('Rubbing alcohol swab'),
        ),
        findsOneWidget,
      );
      expect(find.byType(PestTreatmentTile), findsOneWidget);

      final resolvedChip = find.descendant(
        of: sheet,
        matching: find.widgetWithText(ChoiceChip, 'Resolved'),
      );
      await tester.ensureVisible(resolvedChip);
      await tester.tap(resolvedChip);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      final updated = await tester.runAsync(
        () => h.repo.watchPestIncidents(plantId: plantId).first,
      );
      expect(updated!.single.status, PestStatus.resolved);
    } finally {
      await _disposeHarness(tester, h);
    }
  });
}
