import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const CalculatorApp(),
    );
  }
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String display = '0';
  String previousNumber = '';
  String operation = '';
  bool shouldResetDisplay = false;
  String history = '';
  bool isDarkMode = false;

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

  void onThemeTogglePressed() {
    setState(() {
      isDarkMode = !isDarkMode;
      if (isDarkMode) {
        ThemeMode.system = ThemeMode.dark;
      } else {
        ThemeMode.system = ThemeMode.light;
      }
    });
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
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: onThemeTogglePressed,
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
                    buildButton('+/-', () {
                      setState(() {
                        double value = double.parse(display);
                        display = (-value).toString();
                      });
                    }, color: Colors.orange),
                    buildButton('%', () {
                      setState(() {
                        double value = double.parse(display);
                        display = (value / 100).toString();
                      });
                    }, color: Colors.orange),
                    buildButton(
                      '/',
                      () => onOperationPressed('/'),
                      color: Colors.orange,
                    ),
                  ],
                ),
                Row(
                  children: [
                    buildButton('7', () => onNumberPressed('7')),
                    buildButton('8', () => onNumberPressed('8')),
                    buildButton('9', () => onNumberPressed('9')),
                    buildButton(
                      '*',
                      () => onOperationPressed('*'),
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
                      '-',
                      () => onOperationPressed('-'),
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
                      '+',
                      () => onOperationPressed('+'),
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