import 'package:flutter/material.dart';

import '../entities/user.dart';
import '../repository/i_user_repository.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key, required this.repository});

  final IUserRepository repository;

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  int _page = 1;
  late Future<List<User>> _usersFuture;

  @override
  void initState() {
    super.initState();
    _usersFuture = widget.repository.getUsers(page: _page);
  }

  void _changePage(int page) {
    setState(() {
      _page = page;
      _usersFuture = widget.repository.getUsers(page: page);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Пользователи · стр. $_page')),
      body: FutureBuilder<List<User>>(
        future: _usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Ошибка: ${snapshot.error}'));
          }
          final users = snapshot.data ?? const [];
          if (users.isEmpty) return const Center(child: Text('Пусто'));
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                leading: CircleAvatar(
                  foregroundImage:
                      user.avatar.isEmpty ? null : NetworkImage(user.avatar),
                  child: Text(user.firstName[0]),
                ),
                title: Text(user.fullName),
                subtitle: Text(user.email),
              );
            },
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: _page > 1 ? () => _changePage(_page - 1) : null,
              child: const Text('← Назад'),
            ),
            TextButton(
              onPressed: () => _changePage(_page + 1),
              child: const Text('Вперёд →'),
            ),
          ],
        ),
      ),
    );
  }
}
