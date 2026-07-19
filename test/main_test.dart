import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/main.dart';

void main() {
  group('CalculatorApp', () {
    testWidgets('should display initial state', (tester) async {
      await tester.pumpWidget(const MainApp());
      expect(find.text('0'), findsOneWidget);
      expect(find.text(''), findsOneWidget);
    });

    testWidgets('should display number when pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('should display multiple numbers when pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.tap(find.text('2'));
      await tester.pump();
      expect(find.text('12'), findsOneWidget);
    });

    testWidgets('should display decimal number when pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.tap(find.text('.'));
      await tester.tap(find.text('2'));
      await tester.pump();
      expect(find.text('1.2'), findsOneWidget);
    });

    testWidgets('should display operation when pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.tap(find.text('+'));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
      expect(find.text('+'), findsNothing);
    });

    testWidgets('should display result when equal is pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.tap(find.text('+'));
      await tester.tap(find.text('2'));
      await tester.tap(find.text('='));
      await tester.pump();
      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('should display error when division by zero is attempted', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.tap(find.text('/'));
      await tester.tap(find.text('0'));
      await tester.tap(find.text('='));
      await tester.pump();
      expect(find.text('Error'), findsOneWidget);
    });

    testWidgets('should clear display when clear is pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.tap(find.text('+'));
      await tester.tap(find.text('2'));
      await tester.tap(find.text('C'));
      await tester.pump();
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('should delete last digit when delete is pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.text('1'));
      await tester.tap(find.text('2'));
      await tester.tap(find.text('DEL'));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('should toggle theme when theme toggle is pressed', (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.tap(find.byIcon(Icons.dark_mode));
      await tester.pump();
      expect(find.byIcon(Icons.light_mode), findsOneWidget);
    });
  });
}