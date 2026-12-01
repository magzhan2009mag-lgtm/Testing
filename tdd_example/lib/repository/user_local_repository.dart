import '../entities/user.dart';
import 'i_user_repository.dart';

/// Локальные данные: для работы без сети и для демонстрации.
class UserLocalRepository implements IUserRepository {
  const UserLocalRepository();

  static const _users = [
    User(
      id: 1,
      email: 'magzhan@example.com',
      firstName: 'Magzhan',
      lastName: 'Serik',
      avatar: '',
    ),
    User(
      id: 2,
      email: 'aruzhan@example.com',
      firstName: 'Aruzhan',
      lastName: 'Bek',
      avatar: '',
    ),
  ];

  @override
  Future<List<User>> getUsers({int page = 1}) async => page == 1 ? _users : const [];
}
