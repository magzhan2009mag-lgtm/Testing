import 'package:flutter_test/flutter_test.dart';
import 'package:unit_testing/calculator.dart';

void main() {
  late Calculator calculator;

  // setUp выполняется перед КАЖДЫМ тестом.
  setUp(() => calculator = Calculator());

  group('Сложение и вычитание', () {
    test('2 + 3 = 5', () {
      expect(calculator.add(2, 3), equals(5));
    });

    test('0.1 + 0.2 примерно равно 0.3', () {
      // Дробные числа сравниваем с допуском.
      expect(calculator.add(0.1, 0.2), closeTo(0.3, 0.0001));
    });

    test('10 - 15 = -5 и результат отрицательный', () {
      final result = calculator.subtract(10, 15);
      expect(result, -5);
      expect(result, isNegative);
    });
  });

  group('Умножение и деление', () {
    test('умножение на ноль даёт ноль', () {
      expect(calculator.multiply(123, 0), isZero);
    });

    test('10 / 4 = 2.5', () {
      expect(calculator.divide(10, 4), 2.5);
    });

    test('деление на ноль бросает ArgumentError', () {
      expect(() => calculator.divide(1, 0), throwsArgumentError);
    });
  });

  group('Остальное', () {
    test('20% от 150 = 30', () {
      expect(calculator.percentOf(150, 20), 30);
    });

    test('факториал', () {
      expect(calculator.factorial(0), 1);
      expect(calculator.factorial(5), 120);
      expect(() => calculator.factorial(-1), throwsA(isA<ArgumentError>()));
    });

    test('чётность', () {
      expect(calculator.isEven(4), isTrue);
      expect(calculator.isEven(7), isFalse);
    });

    test('результат — double', () {
      expect(calculator.add(1, 1), isA<double>());
      expect(calculator.divide(9, 3), inInclusiveRange(2.9, 3.1));
    });
  });
}
