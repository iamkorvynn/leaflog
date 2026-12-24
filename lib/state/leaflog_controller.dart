import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../data/leaflog_repository.dart';
import '../domain/logic/backup_serializer.dart';
import '../domain/logic/measurement_trends.dart';
import '../domain/logic/plant_query.dart';
import '../domain/logic/schedule_calculator.dart';
import '../domain/logic/stats_calculator.dart';
import '../domain/models/app_preferences.dart';
import '../domain/models/care_action.dart';
import '../domain/models/due_status.dart';
import '../domain/models/plant_records.dart';
import '../domain/models/units.dart';

/// Reactive application controller exposing derived LeafLog state to the UI.
class LeafLogController extends ChangeNotifier {
  LeafLogController(this.repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now {
    _subscribe();
  }

  final LeafLogRepository repository;
  final DateTime Function() _clock;

  final List<StreamSubscription<dynamic>> _subscriptions = [];

  List<PlantRecord> _plants = const [];
  List<CareScheduleRecord> _schedules = const [];
  List<CareLogRecord> _logs = const [];
  List<GrowthNoteRecord> _growthNotes = const [];
  UserPreferences _preferences = const UserPreferences();
  bool _isLoaded = false;
  int _loadedMask = 0;
  final Completer<void> _loadedCompleter = Completer<void>();

  /// Completes once all five initial Drift streams have emitted.
  Future<void> get initialized => _loadedCompleter.future;

  void _subscribe() {
    _subscriptions.add(
      repository.watchPlants().listen((data) {
        _plants = data;
        _markLoaded(1);
      }),
    );
    _subscriptions.add(
      repository.watchSchedules().listen((data) {
        _schedules = data;
        _markLoaded(2);
      }),
    );
    _subscriptions.add(
      repository.watchLogs().listen((data) {
        _logs = data;
        _markLoaded(4);
      }),
    );
    _subscriptions.add(
      repository.watchGrowthNotes().listen((data) {
        _growthNotes = data;
        _markLoaded(8);
      }),
    );
    _subscriptions.add(
      repository.watchSettings().listen((data) {
        _preferences = data;
        _markLoaded(16);
      }),
    );
  }

  void _markLoaded(int bit) {
    _loadedMask |= bit;
    if (_loadedMask == 31) {
      _isLoaded = true;
      if (!_loadedCompleter.isCompleted) {
        _loadedCompleter.complete();
      }
    }
    notifyListeners();
  }

  DateTime get now => _clock();

  bool get isLoaded => _isLoaded;
  List<PlantRecord> get plants => _plants;
  List<PlantRecord> get activePlants =>
      _plants.where((p) => !p.isArchived).toList();
  List<CareScheduleRecord> get schedules => _schedules;
  List<CareLogRecord> get logs => _logs;
  List<GrowthNoteRecord> get growthNotes => _growthNotes;
  UserPreferences get preferences => _preferences;

  ThemeMode get themeMode {
    switch (_preferences.themeMode) {
      case AppThemeChoice.system:
        return ThemeMode.system;
      case AppThemeChoice.light:
        return ThemeMode.light;
      case AppThemeChoice.dark:
        return ThemeMode.dark;
    }
  }

  UnitSystem get unitSystem => _preferences.unitSystem;

  List<PlantWithSummary> get plantSummaries => _plants
      .map((p) => ScheduleCalculator.summarizePlant(p, _schedules, now: now))
      .toList();

  PlantWithSummary? summaryForPlant(int plantId) {
    for (final p in _plants) {
      if (p.id == plantId) {
        return ScheduleCalculator.summarizePlant(p, _schedules, now: now);
      }
    }
    return null;
  }

  List<ScheduledTask> get actionableTasks =>
      ScheduleCalculator.actionableTasks(_plants, _schedules, now: now);

  Map<CareActionType, List<ScheduledTask>> get groupedActionableTasks =>
      ScheduleCalculator.groupTasksByAction(actionableTasks);

  int get overdueCount =>
      actionableTasks.where((t) => t.status == DueStatus.overdue).length;

  int get dueTodayOnlyCount =>
      actionableTasks.where((t) => t.status == DueStatus.dueToday).length;

  int get totalActionableCount => actionableTasks.length;

  int get doneTodayCount => StatsCalculator.completedOnDay(_logs, day: now);

  double get todayProgress => StatsCalculator.dailyCompletionRatio(
        doneToday: doneTodayCount,
        dueRemaining: totalActionableCount,
      );

  List<String> get distinctRooms => PlantQueryEngine.distinctRooms(_plants);

  Map<String, int> get plantCountsByRoom =>
      PlantQueryEngine.countByRoom(_plants);

  List<PlantWithSummary> queryPlants(PlantFilter filter) =>
      PlantQueryEngine.apply(plantSummaries, filter);

  List<CareLogRecord> logsForPlant(int plantId, {CareActionType? action}) {
    return _logs.where((l) {
      if (l.plantId != plantId) return false;
      if (action != null && l.actionType != action) return false;
      return true;
    }).toList();
  }

  List<GrowthNoteRecord> growthNotesForPlant(int plantId) {
    final list = _growthNotes.where((n) => n.plantId == plantId).toList();
    list.sort((a, b) => b.recordedAt.compareTo(a.recordedAt));
    return list;
  }

  GrowthTrendSummary growthTrendForPlant(int plantId) =>
      MeasurementTrends.summarize(growthNotesForPlant(plantId));

  CareStatsSummary statsSummary({CareActionType? filterAction}) =>
      StatsCalculator.summarize(_logs, now: now, filterAction: filterAction);

  PlantRecord? plantById(int plantId) {
    for (final p in _plants) {
      if (p.id == plantId) return p;
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------

  Future<int> createPlant(PlantDraft draft) => repository.createPlant(draft);

  Future<void> updatePlant(int id, PlantDraft draft) =>
      repository.updatePlant(id, draft);

  Future<void> setPlantArchived(int id, {required bool archived}) =>
      repository.setPlantArchived(id, archived: archived);

  Future<LeafLogBackup?> deletePlantWithSnapshot(int id) async {
    final snap = await repository.snapshotSinglePlant(id);
    await repository.deletePlant(id);
    return snap;
  }

  Future<void> restorePlantSnapshot(LeafLogBackup snapshot) =>
      repository.restorePlantSnapshot(snapshot);

  Future<int> completeCareAction({
    required int plantId,
    required CareActionType action,
    DateTime? performedAt,
    String? notes,
  }) =>
      repository.logCareAction(
        plantId: plantId,
        action: action,
        performedAt: performedAt,
        notes: notes,
      );

  Future<int> skipCareAction({
    required int plantId,
    required CareActionType action,
    String? notes,
  }) =>
      repository.skipCareAction(
        plantId: plantId,
        action: action,
        notes: notes,
      );

  Future<void> snoozeSchedule(int scheduleId, {required int days}) =>
      repository.snoozeSchedule(scheduleId: scheduleId, days: days);

  Future<void> clearSnooze(int scheduleId) =>
      repository.clearSnooze(scheduleId);

  Future<void> undoCareLog(int logId) =>
      repository.deleteCareLog(logId, restoreSchedule: true);

  Future<void> deleteCareLogOnly(int logId) =>
      repository.deleteCareLog(logId, restoreSchedule: false);

  Future<int> addGrowthNote({
    required int plantId,
    required DateTime recordedAt,
    double? heightCm,
    int? leafCount,
    String? note,
  }) =>
      repository.addGrowthNote(
        plantId: plantId,
        recordedAt: recordedAt,
        heightCm: heightCm,
        leafCount: leafCount,
        note: note,
      );

  Future<void> deleteGrowthNote(int noteId) =>
      repository.deleteGrowthNote(noteId);

  Future<void> updatePreferences(UserPreferences next) =>
      repository.saveSettings(next);

  Future<void> completeOnboarding() =>
      repository.saveSettings(_preferences.copyWith(onboardingCompleted: true));

  Future<String> exportBackupJson() => repository.exportBackupJson();

  Future<BackupValidationResult> importBackupJson(String jsonString) =>
      repository.importBackupJson(jsonString);

  Future<void> clearAllData({bool resetSettings = false}) =>
      repository.clearAllData(resetSettings: resetSettings);

  @override
  void dispose() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    super.dispose();
  }
}

/// InheritedNotifier scope providing [LeafLogController] throughout the tree.
class LeafLogScope extends InheritedNotifier<LeafLogController> {
  const LeafLogScope({
    super.key,
    required LeafLogController controller,
    required super.child,
  }) : super(notifier: controller);

  static LeafLogController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LeafLogScope>();
    assert(scope != null, 'LeafLogScope not found in widget tree');
    return scope!.notifier!;
  }
}
