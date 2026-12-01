import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:integration_testing/calculator_page.dart';
import 'package:integration_testing/history_page.dart';
import 'package:integration_testing/main.dart';
import 'package:integration_testing/operation.dart';

/// Запуск на эмуляторе или телефоне:
/// flutter test integration_test/app_test.dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> calculate(
    WidgetTester tester,
    String a,
    String b,
    Operation operation,
  ) async {
    await tester.enterText(find.byKey(CalcKeys.firstField), a);
    await tester.enterText(find.byKey(CalcKeys.secondField), b);
    await tester.tap(find.byKey(CalcKeys.operation(operation)));
    await tester.pumpAndSettle();
  }

  group('Калькулятор: полный сценарий', () {
    testWidgets('считаем, открываем историю и возвращаемся', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      await calculate(tester, '2', '3', Operation.add);
      expect(find.text('Результат: 5'), findsOneWidget);

      await calculate(tester, '10', '4', Operation.divide);
      expect(find.text('Результат: 2.5'), findsOneWidget);

      await calculate(tester, '1', '0', Operation.divide);
      expect(find.text('Деление на ноль'), findsOneWidget);

      // Переход на второй экран.
      await tester.tap(find.byKey(CalcKeys.historyButton));
      await tester.pumpAndSettle();

      expect(find.byKey(HistoryPage.listKey), findsOneWidget);
      expect(find.text('2 + 3 = 5'), findsOneWidget);
      expect(find.text('10 ÷ 4 = 2.5'), findsOneWidget);

      // Назад.
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('Калькулятор'), findsOneWidget);
    });
  });
}
