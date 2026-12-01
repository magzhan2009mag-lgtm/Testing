import '../entities/user.dart';

class UserRepositoryException implements Exception {
  const UserRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Контракт: UI зависит от интерфейса, а не от конкретной реализации.
abstract interface class IUserRepository {
  Future<List<User>> getUsers({int page = 1});
}
