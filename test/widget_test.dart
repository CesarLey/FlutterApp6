import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:counterapp/main.dart';

void main() {
  group('Counter App Tests', () {
    testWidgets('Counter starts at 0', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      expect(find.text('0'), findsOneWidget);
      expect(find.text('clicks...'), findsOneWidget);
    });

    testWidgets('Counter increments when add button is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // Tap the increment button
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      
      expect(find.text('1'), findsOneWidget);
      expect(find.text('clicks...'), findsOneWidget); // Always shows "clicks..."
    });

    testWidgets('Counter decrements when remove button is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // First increment to 2
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      
      expect(find.text('2'), findsOneWidget);
      
      // Then decrement
      await tester.tap(find.byIcon(Icons.remove));
      await tester.pump();
      
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('Counter does not go below 0', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // Try to decrement from 0
      await tester.tap(find.byIcon(Icons.remove));
      await tester.pump();
      
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('Reset button works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // Increment to 5
      for (int i = 0; i < 5; i++) {
        await tester.tap(find.byIcon(Icons.add));
        await tester.pump();
      }
      
      expect(find.text('5'), findsOneWidget);
      
      // Reset counter using the floating action button
      await tester.tap(find.byIcon(Icons.refresh_rounded));
      await tester.pump();
      
      expect(find.text('0'), findsOneWidget);
    });
  });
}
