// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_mobile/screens/main_screen.dart'; // ✅ Update to your path

void main() {
  testWidgets('Main screen navigation smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const MaterialApp(
        home: MainScreen(),
      ),
    );

    // Verify that the home screen starts with "Home" tab.
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Transaction'), findsNothing);

    // Tap the 'Transaction' icon and trigger a frame.
    await tester.tap(find.text('Transaction'));
    await tester.pump();

    // Verify that the 'Transaction' screen appears.
    expect(find.text('Transaction'), findsOneWidget);

    // Tap the 'Feeds' icon and trigger a frame.
    await tester.tap(find.text('Feeds'));
    await tester.pump();

    // Verify that the 'Feeds' screen appears.
    expect(find.text('Feeds'), findsOneWidget);

    // Tap the 'Favorite' icon and trigger a frame.
    await tester.tap(find.text('Favorite'));
    await tester.pump();

    // Verify that the 'Favorite' screen appears.
    expect(find.text('Favorite'), findsOneWidget);

    // Tap the 'Profile' icon and trigger a frame.
    await tester.tap(find.text('Profile'));
    await tester.pump();

    // Verify that the 'Profile' screen appears.
    expect(find.text('Profile'), findsOneWidget);
  });
}