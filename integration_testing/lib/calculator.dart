import 'operation.dart';

class Calculator {
  double calculate(Operation operation, double a, double b) =>
      switch (operation) {
        Operation.add => a + b,
        Operation.subtract => a - b,
        Operation.multiply => a * b,
        Operation.divide => b == 0
            ? throw ArgumentError('Деление на ноль')
            : a / b,
      };

  /// 5.0 -> "5", 2.5 -> "2.5", 1/3 -> "0.33"
  static String format(double value) {
    if (value == value.roundToDouble()) return value.toInt().toString();
    final text = value.toStringAsFixed(2);
    return text.endsWith('0') ? text.substring(0, text.length - 1) : text;
  }
}
