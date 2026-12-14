import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/data/models/auth/auth_model.dart';
import 'package:megaladon/data/repositories/auth/auth_repository.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';

import 'net.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeNet net;
  late MemStorage storage;

  setUp(() {
    net = setupNet();
    storage = MemStorage();
  });

  AuthBloc build() => AuthBloc(
        authRepository: AuthRepository(localeStorage: storage),
        fcmTokenReader: () async => null,
      );

  Future<AuthState> settle(AuthBloc b) =>
      b.stream.firstWhere((s) => s is! AuthLoadingState).timeout(const Duration(seconds: 3));

  test('без сохранённого токена остаётся гостем', () async {
    final b = build()..add(AuthInitialEvent());
    await pumpEventQueue();
    expect(b.state, isA<AuthInitial>());
    expect(b.state.isAuth, isFalse);
    expect(ApiService.auth.token, isNull);
    await b.close();
  });

  test('успешный вход: loading, затем login, токен сохранён', () async {
    net.on('/auth/login', 200, pair('1'));
    final b = build();
    final states = <AuthState>[];
    b.stream.listen(states.add);
    b.add(const AuthLoginEvent('+77001234567', 'password1'));
    await pumpEventQueue();
    expect(states.first, isA<AuthLoadingState>());
    expect(states.last, isA<AuthLoginState>());
    expect(b.state.isAuth, isTrue);
    expect(jsonDecode(storage.values['auth']!)['refresh_token'], 'r1');
    expect(ApiService.auth.token, 'a1');
    await b.close();
  });

  test('вход: тело запроса содержит phone и password', () async {
    net.on('/auth/login', 200, pair('1'));
    final b = build()..add(const AuthLoginEvent('+77001234567', 'password1'));
    await settle(b);
    expect(net.calls.first.data, {'phone': '+77001234567', 'password': 'password1'});
    await b.close();
  });

  test('неверный пароль (422) даёт ошибку сервера, не loading', () async {
    net.on('/auth/login', 422, {'message': 'Неверный пароль'});
    final b = build()..add(const AuthLoginEvent('+77001234567', 'bad'));
    final s = await settle(b);
    expect(s, isA<AuthErrorState>());
    expect((s as AuthErrorState).error.messages, ['Неверный пароль']);
    expect(storage.values['auth'], isNull);
    await b.close();
  });

  test('406 при входе ведёт на подтверждение номера', () async {
    net.on('/auth/login', 406, {'message': 'not verified'});
    final b = build()..add(const AuthLoginEvent('+77001234567', 'password1'));
    expect(await settle(b), const AuthTransitionVerify('+77001234567'));
    await b.close();
  });

  test('500 при входе не оставляет состояние в loading', () async {
    net.on('/auth/login', 500, {'message': 'oops'});
    final b = build()..add(const AuthLoginEvent('+77001234567', 'password1'));
    expect(await settle(b), isA<AuthErrorState>());
    await b.close();
  });

  test('повторный вход во время loading не шлёт второй запрос', () async {
    net.routes['/auth/login'] = (_) async {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      return R(200, pair('1'));
    };
    final b = build()
      ..add(const AuthLoginEvent('+77001234567', 'password1'))
      ..add(const AuthLoginEvent('+77001234567', 'password1'));
    await settle(b);
    await pumpEventQueue();
    expect(net.count('/auth/login'), 1);
    await b.close();
  });

  test('выход чистит хранилище и токен, состояние logout', () async {
    storage.session('a1', 'r1');
    net.on('/auth/logout', 200);
    final b = build()..add(AuthInitialEvent());
    await settle(b);
    b.add(const AuthLogoutEvent());
    expect(await b.stream.first, isA<AuthLogoutState>());
    expect(storage.values['auth'], isNull);
    expect(ApiService.auth.token, isNull);
    expect(b.state.isAuth, isFalse);
    await b.close();
  });

  test('выход по кнопке шлёт DELETE /auth/logout один раз', () async {
    storage.session('a1', 'r1');
    net.on('/auth/logout', 200);
    final b = build()..add(AuthInitialEvent());
    await settle(b);
    b
      ..add(const AuthLogoutEvent())
      ..add(const AuthLogoutEvent());
    await pumpEventQueue();
    expect(net.count('/auth/logout'), 1);
    expect(net.calls.last.method, 'DELETE');
    await b.close();
  });

  test('выход без уведомления сервера не шлёт запрос', () async {
    storage.session('a1', 'r1');
    final b = build()..add(AuthInitialEvent());
    await settle(b);
    await pumpEventQueue();
    b.add(const AuthLogoutEvent(notifyServer: false));
    await pumpEventQueue();
    expect(net.count('/auth/logout'), 0);
    expect(storage.values['auth'], isNull);
    await b.close();
  });

  test('ошибка сервера при выходе всё равно чистит сессию', () async {
    storage.session('a1', 'r1');
    net.on('/auth/logout', 500);
    final b = build()..add(AuthInitialEvent());
    await settle(b);
    b.add(const AuthLogoutEvent());
    await pumpEventQueue();
    expect(b.state, isA<AuthLogoutState>());
    expect(storage.values['auth'], isNull);
    await b.close();
  });

  test('после выхода можно войти снова', () async {
    net.on('/auth/login', 200, pair('2'));
    storage.session('a1', 'r1');
    net.on('/auth/logout', 200);
    final b = build()..add(AuthInitialEvent());
    await settle(b);
    b.add(const AuthLogoutEvent());
    await pumpEventQueue();
    b.add(const AuthLoginEvent('+77001234567', 'password1'));
    await pumpEventQueue();
    expect(b.state, isA<AuthLoginState>());
    expect(ApiService.auth.token, 'a2');
    await b.close();
  });

  test('истёкший токен: один refresh, запрос повторён, пара сохранена', () async {
    storage.session('old', 'r0');
    net.routes['/orders'] = (o) {
      final bearer = o.headers['Authorization'];
      return bearer == 'Bearer a9' ? R(200, {'ok': true}) : R(401, {'message': 'x'});
    };
    net.on('/auth/refresh', 200, pair('9'));
    final b = build()..add(AuthInitialEvent());
    await settle(b);
    final res = await ApiService.I.get<dynamic>('/orders');
    expect(res.statusCode, 200);
    expect(net.count('/auth/refresh'), 1);
    expect(net.count('/orders'), 2);
    expect(jsonDecode(storage.values['auth']!)['token'], 'a9');
    await b.close();
  });

  test('refresh отклонён: гость, без цикла запросов', () async {
    storage.session('old', 'r0');
    net.on('/orders', 401, {'message': 'x'});
    net.on('/auth/refresh', 401, {'message': 'expired'});
    final b = build()..add(AuthInitialEvent());
    await settle(b);
    final states = <AuthState>[];
    b.stream.listen(states.add);
    await expectLater(ApiService.I.get<dynamic>('/orders'), throwsA(anything));
    await pumpEventQueue();
    expect(states.whereType<AuthLogoutState>(), hasLength(1));
    expect(net.count('/auth/refresh'), 1);
    expect(net.count('/orders'), 1);
    expect(storage.values['auth'], isNull);
    expect(ApiService.auth.token, isNull);
    await b.close();
  });

  test('вход: сеть недоступна при старой сессии без refresh, остаёмся в аккаунте', () async {
    storage.session('legacy');
    net.routes['/auth/upgrade-token'] = (o) => throw StateError('offline');
    final b = build()..add(AuthInitialEvent());
    final s = await settle(b).catchError((_) => b.state);
    // Любой сбой апгрейда не должен ронять сессию в гостя.
    expect(s, isA<AuthLoginState>());
    expect(storage.values['auth'], isNotNull);
    await b.close();
  });

  test('verify: 422 даёт сообщение сервера', () async {
    net.on('/auth/confirm-code', 422, {
      'errors': {'code': ['Неверный код']}
    });
    final b = build()..add(const AuthVerifyEvent('+77001234567', '000000'));
    final s = await settle(b);
    expect((s as AuthErrorState).error.messages, ['Неверный код']);
    expect(storage.values['auth'], isNull);
    await b.close();
  });

  test('verify: успех сохраняет пару и ставит токен', () async {
    net.on('/auth/confirm-code', 200, pair('5'));
    final b = build()..add(const AuthVerifyEvent('+77001234567', '123456'));
    final s = await settle(b);
    expect((s as AuthLoginState).auth.token, 'a5');
    expect(ApiService.auth.token, 'a5');
    await b.close();
  });

  test('AuthLoginState помечен isAuth, остальные нет', () {
    expect(AuthLoginState(AuthModel(token: 't')).isAuth, isTrue);
    expect(AuthLogoutState().isAuth, isFalse);
    expect(AuthLoadingState().isAuth, isFalse);
  });
}
