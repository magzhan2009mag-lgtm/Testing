import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_testing/calculator_page.dart';
import 'package:widget_testing/operation.dart';

void main() {
  Future<void> openPage(WidgetTester tester) =>
      tester.pumpWidget(const MaterialApp(home: CalculatorPage()));

  Future<void> calculate(
    WidgetTester tester,
    String a,
    String b,
    Operation operation,
  ) async {
    await tester.enterText(find.byKey(CalcKeys.firstField), a);
    await tester.enterText(find.byKey(CalcKeys.secondField), b);
    await tester.tap(find.byKey(CalcKeys.operation(operation)));
    await tester.pump(); // перерисовать после setState
  }

  testWidgets('на экране два поля и четыре кнопки', (tester) async {
    await openPage(tester);
    expect(find.text('Калькулятор'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byType(FilledButton), findsNWidgets(Operation.values.length));
  });

  testWidgets('2 + 3 = 5', (tester) async {
    await openPage(tester);
    await calculate(tester, '2', '3', Operation.add);
    expect(find.text('Результат: 5'), findsOneWidget);
  });

  testWidgets('7 ÷ 2 = 3.5', (tester) async {
    await openPage(tester);
    await calculate(tester, '7', '2', Operation.divide);
    expect(find.text('Результат: 3.5'), findsOneWidget);
  });

  testWidgets('деление на ноль показывает ошибку', (tester) async {
    await openPage(tester);
    await calculate(tester, '7', '0', Operation.divide);
    expect(find.text('Деление на ноль'), findsOneWidget);
  });

  testWidgets('пустые поля', (tester) async {
    await openPage(tester);
    await tester.tap(find.byKey(CalcKeys.operation(Operation.multiply)));
    await tester.pump();
    final result = tester.widget<Text>(find.byKey(CalcKeys.result));
    expect(result.data, 'Введите два числа');
  });
}
