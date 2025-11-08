// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hostel_outpass_manager/main.dart';
import 'package:hostel_outpass_manager/core/routes/app_routes.dart';

void main() {
  testWidgets('Login screen renders and navigates to dashboard on fake login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    // Splash should appear first
    expect(find.text('Hostel Outpass Manager'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    // Wait for splash navigation transition
    await tester.pumpAndSettle(const Duration(seconds: 3));
    // Now login screen should be visible
    expect(find.text('Student Login'), findsOneWidget);
    expect(find.text('Hostel Outpass Manager'), findsOneWidget);

    // Enter credentials
    await tester.enterText(find.byType(TextFormField).at(0), 'student@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');

    // Tap login
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    // Allow async sign-in delay and navigation
    await tester.pumpAndSettle(const Duration(seconds: 2));

    // After login should navigate to dashboard
    expect(find.text('Student Dashboard'), findsOneWidget);
    // Greeting line
    expect(find.textContaining('Hello'), findsOneWidget);
  });

  testWidgets('Route table contains expected student routes', (WidgetTester tester) async {
    final routes = <String>[
      AppRoutes.studentLogin,
      AppRoutes.studentDashboard,
      AppRoutes.applyOutpass,
      AppRoutes.outpassStatus,
      AppRoutes.studentProfile,
    ];
    // Smoke: just ensure constants are non-empty strings
    for (final r in routes) {
      expect(r.isNotEmpty, true);
    }
  });
}
