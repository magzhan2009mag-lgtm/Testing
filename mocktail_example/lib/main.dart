import 'package:flutter/material.dart';

import 'pages/quote_page.dart';
import 'services/quote_service.dart';

void main() => runApp(MyApp(service: QuoteService()));

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.service});

  final QuoteService service;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mocktail',
      theme: ThemeData(colorSchemeSeed: Colors.brown),
      home: QuotePage(service: service),
    );
  }
}
