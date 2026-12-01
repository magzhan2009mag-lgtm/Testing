/// Чистая логика без Flutter — её удобно покрывать unit-тестами.
class Calculator {
  double add(double a, double b) => a + b;

  double subtract(double a, double b) => a - b;

  double multiply(double a, double b) => a * b;

  double divide(double a, double b) {
    if (b == 0) throw ArgumentError('Деление на ноль');
    return a / b;
  }

  /// [percent] процентов от [value].
  double percentOf(double value, double percent) => value * percent / 100;

  int factorial(int n) {
    if (n < 0) throw ArgumentError('Факториал отрицательного числа');
    return n <= 1 ? 1 : n * factorial(n - 1);
  }

  bool isEven(int n) => n.isEven;
}
