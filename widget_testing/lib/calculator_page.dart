import 'package:flutter/material.dart';

import 'calculator.dart';
import 'operation.dart';

/// Ключи нужны тестам, чтобы находить виджеты: find.byKey(...).
abstract final class CalcKeys {
  static const firstField = Key('firstField');
  static const secondField = Key('secondField');
  static const result = Key('result');
  static Key operation(Operation op) => Key('op_${op.name}');
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _calculator = Calculator();
  final _first = TextEditingController();
  final _second = TextEditingController();
  String _result = '';

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  void _onOperation(Operation operation) {
    final a = double.tryParse(_first.text.replaceAll(',', '.'));
    final b = double.tryParse(_second.text.replaceAll(',', '.'));
    String text;
    if (a == null || b == null) {
      text = 'Введите два числа';
    } else {
      try {
        text = 'Результат: ${Calculator.format(_calculator.calculate(operation, a, b))}';
      } on ArgumentError catch (e) {
        text = '${e.message}';
      }
    }
    setState(() => _result = text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Калькулятор')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              key: CalcKeys.firstField,
              controller: _first,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Первое число'),
            ),
            TextField(
              key: CalcKeys.secondField,
              controller: _second,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Второе число'),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (final op in Operation.values)
                  FilledButton(
                    key: CalcKeys.operation(op),
                    onPressed: () => _onOperation(op),
                    child: Text(op.symbol, style: const TextStyle(fontSize: 20)),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              _result,
              key: CalcKeys.result,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}
