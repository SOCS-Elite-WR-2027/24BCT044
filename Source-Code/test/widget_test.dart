import 'package:absentees_list/app.dart';
import 'package:absentees_list/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<AppState> buildState() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final state = AppState(prefs);
    await state.load();
    return state;
  }

  testWidgets('dashboard shows the selection and the roster summary', (tester) async {
    final state = await buildState();
    await tester.pumpWidget(AppRoot(state: state));
    await tester.pumpAndSettle();

    expect(find.text('Absentees List'), findsOneWidget);
    expect(find.text('Mark attendance'), findsOneWidget);
    expect(find.text('Students'), findsWidgets);
    expect(find.text('28'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('bottom navigation reaches the absentee list', (tester) async {
    final state = await buildState();
    await tester.pumpWidget(AppRoot(state: state));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.list_alt_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Absentee list'), findsWidgets);
    expect(find.text('SARMATHA S'), findsOneWidget);
    expect(find.text('Copy'), findsOneWidget);
  });
}
