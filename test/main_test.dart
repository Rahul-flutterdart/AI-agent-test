import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/main.dart';

void main() {
  group('MainApp', () {
    testWidgets('should render CalculatorApp', (tester) async {
      await tester.pumpWidget(const MainApp());
      expect(find.byType(CalculatorApp), findsOneWidget);
    });

    testWidgets('should toggle theme', (tester) async {
      await tester.pumpWidget(const MainApp());
      final themeMode = tester.state<MainAppState>(find.byType(MainApp));
      expect(themeMode.themeMode, ThemeMode.system);
      await tester.tap(find.byIcon(Icons.dark_mode));
      await tester.pump();
      expect(themeMode.themeMode, ThemeMode.dark);
    });
  });

  group('CalculatorApp', () {
    testWidgets('should render calculator layout', (tester) async {
      await tester.pumpWidget(const MainApp());
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.byType(Column), findsNWidgets(2));
    });

    testWidgets('should display initial value', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      expect(display.display, '0');
    });

    testWidgets('should update display on number press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('1'));
      await tester.pump();
      expect(display.display, '1');
    });

    testWidgets('should update display on operation press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('1'));
      await tester.pump();
      await tester.tap(find.text('+'));
      await tester.pump();
      expect(display.operation, '+');
    });

    testWidgets('should calculate result on equal press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('1'));
      await tester.pump();
      await tester.tap(find.text('+'));
      await tester.pump();
      await tester.tap(find.text('2'));
      await tester.pump();
      await tester.tap(find.text('='));
      await tester.pump();
      expect(display.display, '3.0');
    });

    testWidgets('should clear display on clear press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('1'));
      await tester.pump();
      await tester.tap(find.text('C'));
      await tester.pump();
      expect(display.display, '0');
    });

    testWidgets('should delete last digit on delete press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('12'));
      await tester.pump();
      await tester.tap(find.text('DEL'));
      await tester.pump();
      expect(display.display, '1');
    });

    testWidgets('should add to memory on memory add press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('1'));
      await tester.pump();
      await tester.tap(find.text('M+'));
      await tester.pump();
      expect(display.memory, 1);
    });

    testWidgets('should recall memory on memory recall press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('1'));
      await tester.pump();
      await tester.tap(find.text('M+'));
      await tester.pump();
      await tester.tap(find.text('MR'));
      await tester.pump();
      expect(display.display, '1.0');
    });

    testWidgets('should clear memory on memory clear press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('1'));
      await tester.pump();
      await tester.tap(find.text('M+'));
      await tester.pump();
      await tester.tap(find.text('MC'));
      await tester.pump();
      expect(display.memory, 0);
    });

    testWidgets('should calculate square root on square root press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('4'));
      await tester.pump();
      await tester.tap(find.text('√'));
      await tester.pump();
      expect(display.display, '2.00');
    });

    testWidgets('should calculate percent on percent press', (tester) async {
      await tester.pumpWidget(const MainApp());
      final display = tester.state<_CalculatorAppState>(find.byType(CalculatorApp));
      await tester.tap(find.text('10'));
      await tester.pump();
      await tester.tap(find.text('%'));
      await tester.pump();
      expect(display.display, '0.1');
    });
  });
}