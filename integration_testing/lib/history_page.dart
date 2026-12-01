import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key, required this.history});

  static const listKey = Key('historyList');

  final List<String> history;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('История')),
      body: history.isEmpty
          ? const Center(child: Text('Пока ничего не посчитано'))
          : ListView.builder(
              key: listKey,
              itemCount: history.length,
              itemBuilder: (context, index) => ListTile(
                leading: Text('${history.length - index}.'),
                title: Text(history[index]),
              ),
            ),
    );
  }
}
