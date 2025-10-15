// This is a basic Flutter widget test for Sample Mobile login functionality.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:Sample_mobile/app.dart';
import 'package:Sample_mobile/injection.dart' as di;

void main() {
  setUpAll(() async {
    // Initialize shared preferences for testing
    SharedPreferences.setMockInitialValues({});

    // Setup dependency injection for tests
    await di.init();
  });

  tearDownAll(() {
    GetIt.instance.reset();
  });

  testWidgets('Login page loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify that the login page is displayed
    expect(find.text('Sample Mobile'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    // Verify that form fields are present
    expect(find.byType(TextFormField), findsExactly(2));
    expect(find.byType(ElevatedButton), findsOneWidget);
  });

  testWidgets('Login form validation works', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    // Try to submit empty form
    await tester.tap(find.text('Login'));
    await tester.pump();

    // Should show validation errors
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
  });
}
