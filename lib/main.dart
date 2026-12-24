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
            home: home ?? const SplashScreen(),
          );
        },
      ),
    );
  }
}
