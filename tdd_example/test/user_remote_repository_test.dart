import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tdd_example/repository/i_user_repository.dart';
import 'package:tdd_example/repository/user_remote_repository.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio dio;
  late UserRemoteRepository repository;

  final responseBody = <String, dynamic>{
    'page': 1,
    'data': [
      {
        'id': 1,
        'email': 'george.bluth@reqres.in',
        'first_name': 'George',
        'last_name': 'Bluth',
        'avatar': 'https://reqres.in/img/faces/1-image.jpg',
      },
      {
        'id': 2,
        'email': 'janet.weaver@reqres.in',
        'first_name': 'Janet',
        'last_name': 'Weaver',
        'avatar': 'https://reqres.in/img/faces/2-image.jpg',
      },
    ],
  };

  setUp(() {
    dio = MockDio();
    repository = UserRemoteRepository(dio);
  });

  void stubGet(Future<Response<Map<String, dynamic>>> Function() answer) {
    when(
      () => dio.get<Map<String, dynamic>>(
        '/users',
        queryParameters: any(named: 'queryParameters'),
      ),
    ).thenAnswer((_) => answer());
  }

  test('успешный ответ превращается в список User', () async {
    stubGet(
      () async => Response(
        data: responseBody,
        statusCode: 200,
        requestOptions: RequestOptions(path: '/users'),
      ),
    );

    final users = await repository.getUsers();

    expect(users, hasLength(2));
    expect(users.first.fullName, 'George Bluth');
  });

  test('номер страницы уходит в queryParameters', () async {
    stubGet(
      () async => Response(
        data: <String, dynamic>{'data': <dynamic>[]},
        statusCode: 200,
        requestOptions: RequestOptions(path: '/users'),
      ),
    );

    await repository.getUsers(page: 2);

    verify(
      () => dio.get<Map<String, dynamic>>('/users', queryParameters: {'page': 2}),
    ).called(1);
  });

  test('пустой data -> пустой список', () async {
    stubGet(
      () async => Response(
        data: <String, dynamic>{},
        statusCode: 200,
        requestOptions: RequestOptions(path: '/users'),
      ),
    );

    expect(await repository.getUsers(), isEmpty);
  });

  test('DioException -> UserRepositoryException', () async {
    stubGet(
      () => Future.error(
        DioException(
          requestOptions: RequestOptions(path: '/users'),
          message: 'Connection timeout',
        ),
      ),
    );

    await expectLater(
      repository.getUsers(),
      throwsA(isA<UserRepositoryException>()),
    );
  });
}
