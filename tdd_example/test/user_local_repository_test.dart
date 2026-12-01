import 'package:flutter_test/flutter_test.dart';
import 'package:tdd_example/repository/i_user_repository.dart';
import 'package:tdd_example/repository/user_local_repository.dart';

void main() {
  const IUserRepository repository = UserLocalRepository();

  test('первая страница не пустая', () async {
    expect(await repository.getUsers(), isNotEmpty);
  });

  test('id пользователей уникальны', () async {
    final users = await repository.getUsers();
    expect(users.map((u) => u.id).toSet().length, users.length);
  });

  test('вторая страница пустая', () async {
    expect(await repository.getUsers(page: 2), isEmpty);
  });
}
