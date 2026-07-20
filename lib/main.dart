import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  ThemeMode themeMode = ThemeMode.system;

  void toggleTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),
      themeMode: themeMode,
      home: CalculatorApp(themeMode: themeMode, onThemeToggle: toggleTheme),
    );
  }
}

class CalculatorApp extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onThemeToggle;

  const CalculatorApp({super.key, required this.themeMode, required this.onThemeToggle});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String display = '0';
  String previousNumber = '';
  String operation = '';
  bool shouldResetDisplay = false;
  String history = '';
  double memory = 0;

  void onNumberPressed(String number) {
    setState(() {
      if (display == '0' || shouldResetDisplay) {
        display = number;
        shouldResetDisplay = false;
      } else {
        display += number;
      }
    });
  }

  void onOperationPressed(String op) {
    setState(() {
      if (previousNumber.isEmpty) {
        previousNumber = display;
      } else if (!shouldResetDisplay) {
        calculate();
      }
      operation = op;
      shouldResetDisplay = true;
    });
  }

  void calculate() {
    if (previousNumber.isEmpty || operation.isEmpty) return;

    double num1 = double.parse(previousNumber);
    double num2 = double.parse(display);
    double result = 0;

    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        if (num2 == 0) {
          display = 'Error';
          return;
        }
        result = num1 / num2;
        break;
    }

    display = result.toStringAsFixed(
      result.truncateToDouble() == result ? 0 : 2,
    );
    history = '$previousNumber $operation $display =';
    previousNumber = '';
    operation = '';
    shouldResetDisplay = true;
  }

  void onEqualPressed() {
    calculate();
    setState(() {});
  }

  void onClearPressed() {
    setState(() {
      display = '0';
      previousNumber = '';
      operation = '';
      shouldResetDisplay = false;
      history = '';
    });
  }

  void onDeletePressed() {
    setState(() {
      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = '0';
      }
    });
  }

  void onMemoryAddPressed() {
    setState(() {
      memory += double.parse(display);
    });
  }

  void onMemoryRecallPressed() {
    setState(() {
      display = memory.toString();
    });
  }

  void onMemoryClearPressed() {
    setState(() {
      memory = 0;
    });
  }

  void onSquareRootPressed() {
    setState(() {
      double value = double.parse(display);
      if (value < 0) {
        display = 'Error';
      } else {
        display = sqrt(value).toStringAsFixed(2);
      }
    });
  }

  void onPercentPressed() {
    if (previousNumber.isEmpty) {
      setState(() {
        double value = double.parse(display);
        display = (value / 100).toString();
      });
    } else {
      setState(() {
        double num1 = double.parse(previousNumber);
        double num2 = double.parse(display);
        display = (num1 * (num2 / 100)).toString();
      });
    }
  }

  Widget buildButton(String label, Function() onPressed, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.blue,
            padding: const EdgeInsets.symmetric(vertical: 24),
          ),
          onPressed: onPressed,
          child: Text(
            label,
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              widget.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: widget.onThemeToggle,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[900],
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    history,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    display,
                    style: const TextStyle(
                      fontSize: 48,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    buildButton('C', onClearPressed, color: Colors.red),
                    buildButton('M+', onMemoryAddPressed, color: Colors.orange),
                    buildButton('MR', onMemoryRecallPressed, color: Colors.orange),
                    buildButton('MC', onMemoryClearPressed, color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    buildButton('7', () => onNumberPressed('7')),
                    buildButton('8', () => onNumberPressed('8')),
                    buildButton('9', () => onNumberPressed('9')),
                    buildButton(
                      '/',
                      () => onOperationPressed('/'),
                      color: Colors.orange,
                    ),
                  ],
                ),
                Row(
                  children: [
                    buildButton('4', () => onNumberPressed('4')),
                    buildButton('5', () => onNumberPressed('5')),
                    buildButton('6', () => onNumberPressed('6')),
                    buildButton(
                      '*',
                      () => onOperationPressed('*'),
                      color: Colors.orange,
                    ),
                  ],
                ),
                Row(
                  children: [
                    buildButton('1', () => onNumberPressed('1')),
                    buildButton('2', () => onNumberPressed('2')),
                    buildButton('3', () => onNumberPressed('3')),
                    buildButton(
                      '-',
                      () => onOperationPressed('-'),
                      color: Colors.orange,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 24),
                          ),
                          onPressed: () => onNumberPressed('0'),
                          child: const Text(
                            '0',
                            style: TextStyle(fontSize: 24, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    buildButton('.', () {
                      if (!display.contains('.')) {
                        onNumberPressed('.');
                      }
                    }),
                    buildButton('=', onEqualPressed, color: Colors.green),
                  ],
                ),
                Row(
                  children: [
                    buildButton('DEL', onDeletePressed, color: Colors.red),
                    buildButton('%', onPercentPressed, color: Colors.orange),
                    buildButton('√', onSquareRootPressed, color: Colors.orange),
                    buildButton(
                      '+',
                      () => onOperationPressed('+'),
                      color: Colors.orange,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}