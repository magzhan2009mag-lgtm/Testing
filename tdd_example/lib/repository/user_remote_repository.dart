import 'package:dio/dio.dart';

import '../entities/user.dart';
import 'i_user_repository.dart';

Dio createReqresDio() => Dio(
      BaseOptions(
        baseUrl: 'https://reqres.in/api',
        // reqres.in требует бесплатный ключ в заголовке.
        headers: {'x-api-key': 'reqres-free-v1'},
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

class UserRemoteRepository implements IUserRepository {
  UserRemoteRepository(this._dio);

  final Dio _dio;

  @override
  Future<List<User>> getUsers({int page = 1}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/users',
        queryParameters: {'page': page},
      );
      final data = response.data?['data'] as List<dynamic>? ?? const [];
      return data
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw UserRepositoryException(e.message ?? 'Ошибка сети');
    }
  }
}
