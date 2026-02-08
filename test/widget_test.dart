// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pann_tine/main.dart';

void main() {
  testWidgets('App launches with sign in screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PannTineApp());

    // Verify that the sign in screen is displayed
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(
        find.text('Sign in to continue your learning journey'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('Navigate to sign up screen', (WidgetTester tester) async {
    await tester.pumpWidget(const PannTineApp());

    // Tap the 'Sign Up' link
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    // Verify that we navigated to the sign up screen
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Start your learning journey today'), findsOneWidget);
  });
}
