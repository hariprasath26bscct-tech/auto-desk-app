import 'package:material_ui/material_ui.dart';

import 'app/first_aid_app.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = await AppState.load();
  runApp(FirstAidApp(appState: appState));
}
