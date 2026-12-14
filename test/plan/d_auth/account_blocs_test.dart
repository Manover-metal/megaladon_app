import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/dictionary/city_model.dart';
import 'package:megaladon/data/models/dictionary/company_type_model.dart';
import 'package:megaladon/data/models/request/params/register/register_executor_request_params.dart';
import 'package:megaladon/data/models/request/params/register/register_store_request_params.dart';
import 'package:megaladon/data/models/request/params/register/register_user_request_params.dart';
import 'package:megaladon/logic/register/register_executor/register_executor_bloc.dart';
import 'package:megaladon/logic/register/register_store/register_store_bloc.dart';
import 'package:megaladon/logic/register/register_user/register_user_bloc.dart';
import 'package:megaladon/logic/screens/auth/password_recovery/password_recovery_cubit.dart';
import 'package:megaladon/logic/screens/profile/change_password/change_password_cubit.dart';
import 'package:megaladon/logic/screens/profile/change_phone/change_phone_cubit.dart';
import 'package:megaladon/logic/screens/profile/delete_account/delete_account_cubit.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/screens/profile/profile_screen_cubit.dart';

import 'net.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeNet net;

  setUp(() => net = setupNet());

  final userParams = RegisterUserRequestParams(
    name: 'Айдар',
    phone: '+77001234567',
    password: 'password1',
    passwordConfirmation: 'password1',
    city: CityModel(id: 3, name: 'Алматы'),
  );

  group('регистрация', () {
    test('заказчик: успех и тело запроса', () async {
      net.on('/auth/register', 201, {'message': 'ok'});
      final b = RegisterUserBloc()..add(RegisterUserFetchEvent(userParams));
      await b.stream.firstWhere((s) => s is RegisterUserSuccess);
      expect(net.calls.single.data['city_id'], 3);
      expect(net.calls.single.data['password_confirmation'], 'password1');
      await b.close();
    });

    test('заказчик: 422 раскладывается в сообщения полей', () async {
      net.on('/auth/register', 422, {
        'errors': {
          'phone': ['Телефон занят'],
          'name': ['Имя слишком короткое']
        }
      });
      final b = RegisterUserBloc()..add(RegisterUserFetchEvent(userParams));
      final s = await b.stream.firstWhere((s) => s is RegisterUserError);
      expect((s as RegisterUserError).error.messages,
          ['Телефон занят', 'Имя слишком короткое']);
      await b.close();
    });

    test('заказчик: 500 не оставляет loading', () async {
      net.on('/auth/register', 500, {'message': 'Сервер недоступен'});
      final b = RegisterUserBloc()..add(RegisterUserFetchEvent(userParams));
      final s = await b.stream.firstWhere((s) => s is! RegisterUserLoading);
      expect(s, isA<RegisterUserError>());
      await b.close();
    });

    test('заказчик: повторная отправка во время loading игнорируется', () async {
      net.routes['/auth/register'] = (_) async {
        await Future<void>.delayed(const Duration(milliseconds: 40));
        return R(201, {});
      };
      final b = RegisterUserBloc()
        ..add(RegisterUserFetchEvent(userParams))
        ..add(RegisterUserFetchEvent(userParams));
      await b.stream.firstWhere((s) => s is RegisterUserSuccess);
      await pumpEventQueue();
      expect(net.count('/auth/register'), 1);
      await b.close();
    });

    test('заказчик: ошибка после успеха не залипает, повтор возможен', () async {
      net.on('/auth/register', 422, {'message': 'bad'});
      final b = RegisterUserBloc()..add(RegisterUserFetchEvent(userParams));
      await b.stream.firstWhere((s) => s is RegisterUserError);
      net.on('/auth/register', 201);
      b.add(RegisterUserFetchEvent(userParams));
      await b.stream.firstWhere((s) => s is RegisterUserSuccess);
      await b.close();
    });
  });

  group('восстановление пароля', () {
    test('sendCode: успех', () async {
      net.on('/auth/forgot-password', 200);
      final c = PasswordRecoveryCubit();
      await c.sendCode(phone: '+77001234567');
      expect(c.state.status, PasswordRecoveryStatus.success);
      expect(net.calls.single.data, {'phone': '+77001234567'});
    });

    test('sendCode: 422 даёт error с сообщением', () async {
      net.on('/auth/forgot-password', 422, {'message': 'Номер не найден'});
      final c = PasswordRecoveryCubit();
      await c.sendCode(phone: '+77001234567');
      expect(c.state.status, PasswordRecoveryStatus.error);
      expect(c.state.error!.messages, ['Номер не найден']);
    });

    test('resetPassword: успех и тело запроса', () async {
      net.on('/auth/reset-password', 200);
      final c = PasswordRecoveryCubit();
      await c.resetPassword(
          phone: '+77001234567',
          code: '123456',
          password: 'newpass12',
          passwordConfirmation: 'newpass12');
      expect(c.state.status, PasswordRecoveryStatus.success2);
      expect(net.calls.single.data['password_confirmation'], 'newpass12');
      expect(net.calls.single.data['code'], '123456');
    });

    test('resetPassword: неверный код — error2', () async {
      net.on('/auth/reset-password', 422, {
        'errors': {'code': ['Неверный код']}
      });
      final c = PasswordRecoveryCubit();
      await c.resetPassword(
          phone: '+77001234567',
          code: '000000',
          password: 'newpass12',
          passwordConfirmation: 'newpass12');
      expect(c.state.status, PasswordRecoveryStatus.error2);
      expect(c.state.error!.messages, ['Неверный код']);
    });

    test('sendCode: повторный вызов во время loading игнорируется', () async {
      net.routes['/auth/forgot-password'] = (_) async {
        await Future<void>.delayed(const Duration(milliseconds: 40));
        return R(200, {});
      };
      final c = PasswordRecoveryCubit();
      await Future.wait([
        c.sendCode(phone: '+77001234567'),
        c.sendCode(phone: '+77001234567'),
      ]);
      expect(net.count('/auth/forgot-password'), 1);
    });
  });

  group('смена пароля', () {
    test('check: короткий новый пароль невалиден', () {
      final c = ChangePasswordCubit(AuthBloc());
      expect(
          c.check(
              oldPassword: 'oldpass12',
              password: 'short',
              passwordConfirmation: 'short'),
          isFalse);
      expect(c.state.password.isValid, isFalse);
      expect(c.state.oldPassword.isValid, isTrue);
    });

    test('check: пустой старый пароль невалиден', () {
      final c = ChangePasswordCubit(AuthBloc());
      expect(
          c.check(
              oldPassword: '',
              password: 'newpass12',
              passwordConfirmation: 'newpass12'),
          isFalse);
    });

    test('check: расхождение подтверждения невалидно', () {
      final c = ChangePasswordCubit(AuthBloc());
      expect(
          c.check(
              oldPassword: 'oldpass12',
              password: 'newpass12',
              passwordConfirmation: 'newpass13'),
          isFalse);
    });

    test('changePassword: успех шлёт три поля', () async {
      net.on('/user/change-password', 200);
      final c = ChangePasswordCubit(AuthBloc());
      await c.changePassword(
          oldPassword: 'oldpass12',
          password: 'newpass12',
          passwordConfirmation: 'newpass12');
      expect(c.state.status, ChangePasswordStatus.success);
      expect(net.calls.single.data['old_password'], 'oldpass12');
    });

    test('changePassword: неверный старый пароль — error', () async {
      net.on('/user/change-password', 422, {
        'errors': {'old_password': ['Неверный пароль']}
      });
      final c = ChangePasswordCubit(AuthBloc());
      await c.changePassword(
          oldPassword: 'bad',
          password: 'newpass12',
          passwordConfirmation: 'newpass12');
      expect(c.state.status, ChangePasswordStatus.error);
      expect(c.state.error!.messages, ['Неверный пароль']);
    });
  });

  group('смена телефона', () {
    ChangePhoneCubit build() {
      final auth = AuthBloc();
      return ChangePhoneCubit(ProfileScreenCubit(auth), auth);
    }

    test('checkStep1: пустой телефон невалиден', () {
      expect(build().checkStep1(phone: '', password: 'password1'), isFalse);
    });

    test('checkStep1: короткий пароль невалиден', () {
      expect(build().checkStep1(phone: '+77001234567', password: '123'),
          isFalse);
    });

    test('checkStep2: короткий код невалиден', () {
      final c = build();
      expect(c.checkStep2(phone: '+77001234567', code: '12'), isFalse);
      expect(c.state.status, ChangePhoneStatus.initial2);
    });

    test('step1: успех отправляет new_phone и password', () async {
      net.on('/user/change-phone/start', 200);
      final c = build();
      await c.changePhoneStart(phone: '+77001234567', password: 'password1');
      expect(c.state.status, ChangePhoneStatus.success);
      expect(net.calls.single.data,
          {'new_phone': '+77001234567', 'password': 'password1'});
    });

    test('step1: неверный пароль — error', () async {
      net.on('/user/change-phone/start', 422, {'message': 'Неверный пароль'});
      final c = build();
      await c.changePhoneStart(phone: '+77001234567', password: 'bad');
      expect(c.state.status, ChangePhoneStatus.error);
      expect(c.state.error!.messages, ['Неверный пароль']);
    });

    test('step2: неверный код — error2', () async {
      net.on('/user/change-phone/end', 422, {'message': 'Неверный код'});
      final c = build();
      await c.changePhoneEnd(phone: '+77001234567', code: '000000');
      expect(c.state.status, ChangePhoneStatus.error2);
    });

    test('step2: успех обновляет профиль', () async {
      net.on('/user/change-phone/end', 200);
      net.on('/user/profile', 200, {'id': 1, 'name': 'Айдар', 'phone': '+77001234567'});
      final c = build();
      await c.changePhoneEnd(phone: '+77001234567', code: '123456');
      await pumpEventQueue();
      expect(c.state.status, ChangePhoneStatus.success2);
      expect(net.calls.map((e) => e.path), contains('/user/change-phone/end'));
    });
  });

  group('удаление аккаунта', () {
    test('шлёт DELETE с паролем', () async {
      net.on('/user/delete-account', 200);
      final c = DeleteAccountCubit(AuthBloc());
      await c.deleteAccount('secret123');
      expect(net.calls.single.method, 'DELETE');
      expect(net.calls.single.data, {'password': 'secret123'});
      expect(c.state.status, DeleteAccountStatus.success);
    });

    test('неверный пароль: сообщение сервера', () async {
      net.on('/user/delete-account', 422, {'message': 'Неверный пароль'});
      final c = DeleteAccountCubit(AuthBloc());
      await c.deleteAccount('bad');
      expect(c.state.error!.messages, ['Неверный пароль']);
    });

    test('повторное нажатие во время loading игнорируется', () async {
      net.routes['/user/delete-account'] = (_) async {
        await Future<void>.delayed(const Duration(milliseconds: 40));
        return R(200, {});
      };
      final c = DeleteAccountCubit(AuthBloc());
      await Future.wait([c.deleteAccount('p'), c.deleteAccount('p')]);
      expect(net.count('/user/delete-account'), 1);
    });
  });

  group('регистрация исполнителя и магазина', () {
    test('исполнитель: 422 в сообщения, не loading', () async {
      net.on('/auth/register-executor', 422, {
        'errors': {'bin': ['БИН неверный']}
      });
      final b = RegisterExecutorBloc()
        ..add(const RegisterExecutorFetchEvent(
            params: RegisterExecutorRequestParams(
                name: 'ИП', bin: '1', fullAddress: 'Алматы')));
      final s = await b.stream.firstWhere((s) => s is! RegisterExecutorLoading);
      expect((s as RegisterExecutorError).error.messages, ['БИН неверный']);
      expect(net.calls.single.data['bin'], '1');
      await b.close();
    });

    test('магазин: 500 даёт ошибку, а не loading', () async {
      net.on('/auth/register-store', 500, {'message': 'Сбой'});
      final b = RegisterStoreBloc()
        ..add(RegisterStoreFetchEvent(
            params: RegisterStoreRequestParams(
            name: 'Shop',
            bin: '123456789012',
            fullAddress: 'Астана',
            city: CityModel(id: 1, name: 'Астана'),
            type: CompanyTypeModel(id: 1, name: 'ТОО'),
            contacts: const [])));
      final s = await b.stream.firstWhere((s) => s is! RegisterStoreLoading);
      expect((s as RegisterStoreError).error.messages, ['Server error. Please try again later']);
      await b.close();
    });
  });
}
