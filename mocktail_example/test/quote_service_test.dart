import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:mocktail_example/services/quote_service.dart';

/// Mock: класс-заглушка, поведение задаём через when(...).
class MockHttpClient extends Mock implements http.Client {}

void main() {
  late MockHttpClient client;
  late QuoteService service;

  // any() для Uri требует «запасное» значение этого типа.
  setUpAll(() => registerFallbackValue(Uri()));

  setUp(() {
    client = MockHttpClient();
    service = QuoteService(client: client);
  });

  test('200: возвращает цитату', () async {
    when(() => client.get(any())).thenAnswer(
      (_) async => http.Response(
        '{"id": 7, "quote": "Stay hungry, stay foolish.", "author": "Steve Jobs"}',
        200,
      ),
    );

    final quote = await service.getRandomQuote();

    expect(quote.id, 7);
    expect(quote.author, 'Steve Jobs');
    // Проверяем, что запрос ушёл ровно один раз и на нужный адрес.
    verify(() => client.get(QuoteService.randomQuoteUri)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('500: бросает QuoteException', () async {
    when(() => client.get(any())).thenAnswer((_) async => http.Response('', 500));

    await expectLater(service.getRandomQuote(), throwsA(isA<QuoteException>()));
  });

  test('нет сети: бросает QuoteException с понятным текстом', () async {
    when(() => client.get(any())).thenThrow(Exception('SocketException'));

    await expectLater(
      service.getRandomQuote(),
      throwsA(
        isA<QuoteException>().having((e) => e.message, 'message', 'Нет соединения с сервером'),
      ),
    );
  });
}
