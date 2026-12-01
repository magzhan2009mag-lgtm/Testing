import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/quote.dart';

class QuoteException implements Exception {
  const QuoteException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Сервис получает http.Client через конструктор —
/// поэтому в тестах вместо настоящего клиента можно подставить mock.
class QuoteService {
  QuoteService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static final randomQuoteUri = Uri.parse('https://dummyjson.com/quotes/random');

  Future<Quote> getRandomQuote() async {
    final http.Response response;
    try {
      response = await _client.get(randomQuoteUri);
    } catch (_) {
      throw const QuoteException('Нет соединения с сервером');
    }
    if (response.statusCode != 200) {
      throw QuoteException('Ошибка сервера: ${response.statusCode}');
    }
    return Quote.fromJson(json.decode(response.body) as Map<String, dynamic>);
  }
}
