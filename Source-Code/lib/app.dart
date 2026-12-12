import 'package:flutter/material.dart';

import 'constants.dart';
import 'screens/home_shell.dart';
import 'state/app_scope.dart';
import 'state/app_state.dart';
import 'theme.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key, required this.state, this.initialTab = 0});

  final AppState state;
  final int initialTab;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: AbsenteesApp(initialTab: initialTab),
    );
  }
}

class AbsenteesApp extends StatelessWidget {
  const AbsenteesApp({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: AppTheme.modeFrom(state.settings.themeMode),
      home: HomeShell(initialIndex: initialTab),
    );
  }
}
