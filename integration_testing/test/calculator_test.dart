import 'package:flutter_test/flutter_test.dart';
import 'package:integration_testing/calculator.dart';
import 'package:integration_testing/operation.dart';

void main() {
  final calculator = Calculator();

  test('все операции', () {
    expect(calculator.calculate(Operation.add, 2, 3), 5);
    expect(calculator.calculate(Operation.subtract, 2, 3), -1);
    expect(calculator.calculate(Operation.multiply, 4, 2.5), 10);
    expect(calculator.calculate(Operation.divide, 1, 4), 0.25);
  });

  test('деление на ноль', () {
    expect(() => calculator.calculate(Operation.divide, 1, 0), throwsArgumentError);
  });

  test('форматирование', () {
    expect(Calculator.format(5), '5');
    expect(Calculator.format(2.5), '2.5');
    expect(Calculator.format(1 / 3), '0.33');
  });
}
