import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import 'app_shell.dart';
import 'app_theme.dart';

class FirstAidApp extends StatelessWidget {
  const FirstAidApp({required this.appState, super.key});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'First Aid Assist',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: AppShell(appState: appState),
    );
  }
}
