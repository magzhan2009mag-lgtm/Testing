class Quote {
  const Quote({required this.id, required this.text, required this.author});

  final int id;
  final String text;
  final String author;

  /// Формат https://dummyjson.com/quotes/random
  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
        id: json['id'] as int,
        text: json['quote'] as String,
        author: json['author'] as String,
      );
}
