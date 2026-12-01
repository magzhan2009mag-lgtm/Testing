import 'package:flutter/material.dart';

import 'calculator.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unit testing',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _calculator = Calculator();
  final _a = TextEditingController();
  final _b = TextEditingController();
  String _result = '';

  @override
  void dispose() {
    _a.dispose();
    _b.dispose();
    super.dispose();
  }

  void _calculate(double Function(double, double) operation) {
    final a = double.tryParse(_a.text.replaceAll(',', '.'));
    final b = double.tryParse(_b.text.replaceAll(',', '.'));
    if (a == null || b == null) {
      setState(() => _result = 'Введите два числа');
      return;
    }
    try {
      final value = operation(a, b);
      setState(() => _result = 'Результат: $value');
    } on ArgumentError catch (e) {
      setState(() => _result = '${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Калькулятор (unit-тесты)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _a,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Число A'),
            ),
            TextField(
              controller: _b,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Число B'),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(onPressed: () => _calculate(_calculator.add), child: const Text('+')),
                FilledButton(onPressed: () => _calculate(_calculator.subtract), child: const Text('−')),
                FilledButton(onPressed: () => _calculate(_calculator.multiply), child: const Text('×')),
                FilledButton(onPressed: () => _calculate(_calculator.divide), child: const Text('÷')),
                FilledButton(onPressed: () => _calculate(_calculator.percentOf), child: const Text('A% от B')),
              ],
            ),
            const SizedBox(height: 24),
            Text(_result, style: Theme.of(context).textTheme.headlineSmall),
            const Spacer(),
            const Text('Тесты: flutter test test/calculator_test.dart'),
          ],
        ),
      ),
    );
  }
}
