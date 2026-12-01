import 'package:flutter_test/flutter_test.dart';
import 'package:tdd_example/entities/user.dart';

/// Шаг 1 (RED): тест написан до класса User — сначала он не компилировался.
/// Шаг 2 (GREEN): написали User.fromJson, тест прошёл.
/// Шаг 3 (REFACTOR): добавили == и hashCode, тесты всё ещё зелёные.
void main() {
  final json = {
    'id': 7,
    'email': 'michael.lawson@reqres.in',
    'first_name': 'Michael',
    'last_name': 'Lawson',
    'avatar': 'https://reqres.in/img/faces/7-image.jpg',
  };

  test('fromJson читает все поля', () {
    final user = User.fromJson(json);
    expect(user.id, 7);
    expect(user.email, 'michael.lawson@reqres.in');
    expect(user.firstName, 'Michael');
    expect(user.lastName, 'Lawson');
    expect(user.avatar, endsWith('7-image.jpg'));
  });

  test('fullName = имя + фамилия', () {
    expect(User.fromJson(json).fullName, 'Michael Lawson');
  });

  test('одинаковые данные — равные объекты', () {
    expect(User.fromJson(json), User.fromJson(Map.of(json)));
  });

  test('нет обязательного поля — ошибка', () {
    final broken = Map.of(json)..remove('email');
    expect(() => User.fromJson(broken), throwsA(isA<TypeError>()));
  });
}
