import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_example/models/quote.dart';
import 'package:mocktail_example/pages/quote_page.dart';
import 'package:mocktail_example/services/quote_service.dart';

/// Подменяем весь сервис: в widget-тесте сеть не нужна.
class MockQuoteService extends Mock implements QuoteService {}

void main() {
  late MockQuoteService service;

  setUp(() => service = MockQuoteService());

  Future<void> pumpPage(WidgetTester tester) =>
      tester.pumpWidget(MaterialApp(home: QuotePage(service: service)));

  testWidgets('сначала подсказка', (tester) async {
    await pumpPage(tester);
    expect(find.text('Нажми кнопку, чтобы получить цитату'), findsOneWidget);
    verifyNever(() => service.getRandomQuote());
  });

  testWidgets('показывает цитату из сервиса', (tester) async {
    when(() => service.getRandomQuote()).thenAnswer(
      (_) async => const Quote(id: 1, text: 'Talk is cheap', author: 'Linus'),
    );

    await pumpPage(tester);
    await tester.tap(find.byKey(QuotePage.loadButtonKey));
    await tester.pumpAndSettle();

    expect(find.text('«Talk is cheap»'), findsOneWidget);
    expect(find.text('— Linus'), findsOneWidget);
    verify(() => service.getRandomQuote()).called(1);
  });

  testWidgets('показывает ошибку', (tester) async {
    when(() => service.getRandomQuote())
        .thenThrow(const QuoteException('Ошибка сервера: 503'));

    await pumpPage(tester);
    await tester.tap(find.byKey(QuotePage.loadButtonKey));
    await tester.pumpAndSettle();

    expect(find.text('Ошибка сервера: 503'), findsOneWidget);
  });
}
