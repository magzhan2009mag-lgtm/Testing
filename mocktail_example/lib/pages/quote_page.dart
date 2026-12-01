import 'package:flutter/material.dart';

import '../models/quote.dart';
import '../services/quote_service.dart';

class QuotePage extends StatefulWidget {
  const QuotePage({super.key, required this.service});

  final QuoteService service;

  static const loadButtonKey = Key('loadQuote');

  @override
  State<QuotePage> createState() => _QuotePageState();
}

class _QuotePageState extends State<QuotePage> {
  Quote? _quote;
  String? _error;
  bool _loading = false;

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final quote = await widget.service.getRandomQuote();
      if (mounted) setState(() => _quote = quote);
    } on QuoteException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Цитата дня')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: _loading
              ? const CircularProgressIndicator()
              : _error != null
                  ? Text(_error!, style: const TextStyle(color: Colors.red))
                  : _quote == null
                      ? const Text('Нажми кнопку, чтобы получить цитату')
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '«${_quote!.text}»',
                              textAlign: TextAlign.center,
                              style: textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            Text('— ${_quote!.author}', style: textTheme.titleSmall),
                          ],
                        ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: QuotePage.loadButtonKey,
        onPressed: _loading ? null : _load,
        icon: const Icon(Icons.format_quote),
        label: const Text('Новая цитата'),
      ),
    );
  }
}
