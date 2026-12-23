import 'package:material_ui/material_ui.dart';

import 'data/leaflog_database.dart';
import 'data/leaflog_repository.dart';
import 'screens/splash_screen.dart';
import 'state/leaflog_controller.dart';
import 'theme/leaflog_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final database = LeafLogDatabase.persistent();
  final repository = LeafLogRepository(database);
  final controller = LeafLogController(repository);
  runApp(LeafLogApp(controller: controller));
}

/// Root widget for LeafLog.
class LeafLogApp extends StatelessWidget {
  const LeafLogApp({
    super.key,
    required this.controller,
    this.home,
  });

  final LeafLogController controller;
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return LeafLogScope(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'LeafLog',
            debugShowCheckedModeBanner: false,
            theme: LeafTheme.light(),
            darkTheme: LeafTheme.dark(),
            themeMode: controller.themeMode,
            // Support large system text while keeping layouts intact:
            // scale between 0.85x and 1.6x of the design size.
            builder: (context, child) {
              final media = MediaQuery.of(context);
              return MediaQuery(
                data: media.copyWith(
                  textScaler: media.textScaler.clamp(
                    minScaleFactor: 0.85,
                    maxScaleFactor: 1.6,
                  ),
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
            home: home ?? const SplashScreen(),
          );
        },
      ),
    );
  }
}
