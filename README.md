# Основы тестирования

Раздел 17 курса «Изучаем Flutter». Документация: https://docs.flutter.dev/testing

## Конспект: виды тестов

| Тест | Что проверяет | Скорость | Где лежит |
|---|---|---|---|
| Unit | одну функцию / класс без UI | очень быстро | `test/` |
| Widget | один экран или виджет в тестовом окружении | быстро | `test/`, `testWidgets` |
| Integration | всё приложение на эмуляторе или телефоне | медленно | `integration_test/` |

Mock — объект-заглушка, который подменяет настоящую зависимость (сеть, БД), чтобы тест был быстрым и предсказуемым.
TDD — сначала пишем падающий тест (RED), потом минимальный код, чтобы тест прошёл (GREEN), потом улучшаем код, не ломая тесты (REFACTOR).

## Проекты

| Урок | Проект | Тесты |
|---|---|---|
| Введение | конспект выше | — |
| Основы Unit тестирования | [unit_testing](unit_testing) | `test/calculator_test.dart`: `group`, `setUp`, `closeTo`, `throwsArgumentError`, `isA` |
| Основы Widget тестирования | [widget_testing](widget_testing) | `test/calculator_page_test.dart`: `pumpWidget`, `enterText`, `tap`, `find.byKey`, `findsNWidgets` |
| Основы Integration тестирования | [integration_testing](integration_testing) | `integration_test/app_test.dart`: полный сценарий с переходом на экран истории |
| Основы работы с Mocktail | [mocktail_example](mocktail_example) | mock `http.Client` и mock сервиса: `when`, `thenAnswer`, `thenThrow`, `verify`, `registerFallbackValue` |
| Основы TDD | [tdd_example](tdd_example) | `User`, локальный и удалённый репозиторий (dio + reqres.in), mock `Dio` |

## Запуск

```
cd Testing/widget_testing
flutter pub get
flutter test

# integration-тест — на запущенном эмуляторе
cd Testing/integration_testing
flutter test integration_test/app_test.dart
```
