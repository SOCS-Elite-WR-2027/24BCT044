import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final state = AppState(prefs);
  await state.load();

  // Optional deep link for demos/screenshots: /?tab=students|absentees|settings
  final tab = Uri.base.queryParameters['tab'];
  final initialTab = switch (tab) {
    'students' => 1,
    'absentees' => 2,
    'settings' => 3,
    _ => 0,
  };

  runApp(AppRoot(state: state, initialTab: initialTab));
}
