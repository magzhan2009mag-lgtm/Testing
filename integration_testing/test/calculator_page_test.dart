import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_testing/calculator_page.dart';
import 'package:integration_testing/operation.dart';

void main() {
  testWidgets('пустая история', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CalculatorPage()));
    await tester.tap(find.byKey(CalcKeys.historyButton));
    await tester.pumpAndSettle();
    expect(find.text('Пока ничего не посчитано'), findsOneWidget);
  });

  testWidgets('3 × 3 = 9', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CalculatorPage()));
    await tester.enterText(find.byKey(CalcKeys.firstField), '3');
    await tester.enterText(find.byKey(CalcKeys.secondField), '3');
    await tester.tap(find.byKey(CalcKeys.operation(Operation.multiply)));
    await tester.pump();
    expect(find.text('Результат: 9'), findsOneWidget);
  });
}
