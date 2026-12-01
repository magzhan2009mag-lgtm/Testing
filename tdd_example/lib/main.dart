import 'package:flutter/material.dart';

import 'page/user_page.dart';
import 'repository/user_remote_repository.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TDD',
      theme: ThemeData(colorSchemeSeed: Colors.green),
      home: UserPage(repository: UserRemoteRepository(createReqresDio())),
    );
  }
}
