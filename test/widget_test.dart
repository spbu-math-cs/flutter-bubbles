// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:bubbles/bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bubbles/main.dart';

void main() {
  testWidgets('Bubble generator UI test', (WidgetTester tester) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Initial bubble count should be 5
    expect(find.text('5'), findsOneWidget);

    // Tap the '+' icon and check the count increases
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('6'), findsOneWidget);

    // Tap the '-' icon and check the count decreases
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('5'), findsOneWidget);

    // Tap the FAB to generate bubbles
    await tester.tap(find.byIcon(Icons.bubble_chart));
    await tester.pump();

    // There should be 5 Bubble widgets
    expect(find.byType(Bubble), findsNWidgets(5));

    // Increase bubble count and generate again
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.bubble_chart));
    await tester.pump();
    expect(find.byType(Bubble), findsNWidgets(6));
  });
}

