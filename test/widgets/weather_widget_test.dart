import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:leaflog/data/leaflog_database.dart';
import 'package:leaflog/data/leaflog_repository.dart';
import 'package:leaflog/data/weather_repository.dart';
import 'package:leaflog/domain/models/care_action.dart';
import 'package:leaflog/domain/models/light_level.dart';
import 'package:leaflog/domain/models/weather_records.dart';
import 'package:leaflog/main.dart';
import 'package:leaflog/screens/weather_screen.dart';
import 'package:leaflog/state/leaflog_controller.dart';
import 'package:leaflog/widgets/phosphor_shim.dart';
import 'package:leaflog/widgets/weather_widgets.dart';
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
  testWidgets('WeatherScreen shows empty state with manual-entry note', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const WeatherScreen()),
      );
      await _settleDb(tester);

      expect(find.text('Weather & forecast'), findsOneWidget);
      expect(find.text('No weather logged yet'), findsOneWidget);
      expect(find.text('Log weather'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('WeatherScreen renders summary, banner, forecast, and delete with undo', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.createPlant(
          const PlantDraft(
            name: 'Calathea',
            lightLevel: LightLevel.medium,
            waterIntervalDays: 5,
          ),
        );
        await h.repo.addWeatherEntry(
          recordedAt: DateTime(2026, 12, 23),
          condition: WeatherCondition.rainy,
          tempC: 17,
          humidityPct: 80,
          rainfallMm: 8,
          note: 'Steady overnight shower',
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const WeatherScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(WeatherSummaryCard), findsOneWidget);
      expect(find.byType(AdjustmentBanner), findsOneWidget);
      expect(find.byType(WeatherEntryTile), findsOneWidget);
      expect(find.text('Delay watering by 3 days'), findsOneWidget);
      expect(find.text('Calathea'), findsOneWidget);
      expect(find.text('Steady overnight shower'), findsOneWidget);

      await tester.ensureVisible(
        find.byIcon(PhosphorIconsRegular.trash.primary).first,
      );
      await tester.tap(find.byIcon(PhosphorIconsRegular.trash.primary).first);
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('No weather logged yet'), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(WeatherEntryTile), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Apply to watering snoozes active water schedule after confirm', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.createPlant(
          const PlantDraft(
            name: 'Ficus',
            lightLevel: LightLevel.brightIndirect,
            waterIntervalDays: 7,
          ),
        );
        await h.repo.addWeatherEntry(
          recordedAt: DateTime(2026, 12, 24),
          condition: WeatherCondition.rainy,
          rainfallMm: 6,
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const WeatherScreen()),
      );
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      await tester.tap(find.text('Apply to watering'));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Apply to watering?'), findsOneWidget);
      expect(find.text('Snooze +2d'), findsOneWidget);

      await tester.tap(find.text('Snooze +2d'));
      await _settleDb(tester);

      final waterSchedule = h.ctrl.schedules.firstWhere(
        (s) => s.actionType == CareActionType.water,
      );
      expect(waterSchedule.snoozedUntil, DateTime(2026, 12, 26));
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Apply to watering explains no delay when adjustment <= 0', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.runAsync(() async {
        await h.repo.addWeatherEntry(
          recordedAt: DateTime(2026, 12, 24),
          condition: WeatherCondition.hot,
          tempC: 33,
        );
      });

      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const WeatherScreen()),
      );
      await _settleDb(tester);

      await tester.tap(find.text('Apply to watering'));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('No delay applied'), findsOneWidget);
      await tester.tap(find.text('Got it'));
      await tester.pump(const Duration(milliseconds: 250));
    } finally {
      await _disposeHarness(tester, h);
    }
  });

  testWidgets('Log weather form validates ranges and saves entry', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final h = await _createHarness(tester);
    try {
      await tester.pumpWidget(
        LeafLogApp(controller: h.ctrl, home: const WeatherScreen()),
      );
      await _settleDb(tester);

      await tester.tap(find.text('Log weather'));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 450));

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Humidity (%)'),
        '150',
      );
      await tester.ensureVisible(find.text('Save weather entry'));
      await tester.tap(find.text('Save weather entry'));
      await tester.pump(const Duration(milliseconds: 250));

      expect(find.text('Range: 0 to 100%.'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Humidity (%)'),
        '78',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Rainfall (mm)'),
        '5.5',
      );
      await tester.tap(find.text('Save weather entry'));
      await _settleDb(tester);
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(WeatherEntryTile), findsOneWidget);
      expect(find.text('78% humidity'), findsOneWidget);
      expect(find.text('5.5 mm rain'), findsOneWidget);
    } finally {
      await _disposeHarness(tester, h);
    }
  });
}
