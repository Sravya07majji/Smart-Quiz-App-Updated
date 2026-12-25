import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz_app/screens/home_screen.dart';

void main() {
  testWidgets('Smart Quiz App home screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(isDarkMode: false, onToggleTheme: () {})),
    );

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
