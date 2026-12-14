import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/contact_model.dart';
import 'package:megaladon/data/models/dictionary/category_model.dart';
import 'package:megaladon/data/models/dictionary/company_type_model.dart';
import 'package:megaladon/logic/form/auth/auth_form_cubit.dart';
import 'package:megaladon/logic/form/register/register_executor/register_executor_form_cubit.dart';
import 'package:megaladon/logic/form/register/register_store/register_store_form_cubit.dart';
import 'package:megaladon/logic/form/register/register_user/register_user_form_cubit.dart';
import 'package:megaladon/logic/form/update/executor/change_executor_form_cubit.dart';
import 'package:megaladon/logic/form/update/store/change_store_form_cubit.dart';
import 'package:megaladon/logic/form/verify/verify_form_cubit.dart';

import 'helpers.dart';

void main() {
  group('AuthFormCubit', () {
    late AuthFormCubit c;
    setUp(() => c = AuthFormCubit());

    test('начальное состояние: невалидно, 0 попыток', () {
      expect(c.state.status, isFalse);
      expect(c.state.countTry, 0);
    });
    test('телефон и пароль валидны', () {
      expect(c.checkLogin(phone: '+77001112233', password: '12345678'), isTrue);
      expect(c.state.status, isTrue);
    });
    test('пустой телефон невалиден', () {
      expect(c.checkLogin(phone: '', password: '12345678'), isFalse);
      expect(c.state.phone.isValid, isFalse);
    });
    test('короткий пароль невалиден', () {
      expect(c.checkLogin(phone: '+77001112233', password: '1234567'), isFalse);
      expect(c.state.password.isValid, isFalse);
    });
    test('пароль из 8 символов проходит', () {
      c.checkLogin(phone: '+77001112233', password: '12345678');
      expect(c.state.password.isValid, isTrue);
    });
    test('каждая проверка увеличивает countTry', () {
      c.checkLogin(phone: '', password: '');
      c.checkLogin(phone: '', password: '');
      expect(c.state.countTry, 2);
    });
    test('исправление полей делает форму валидной', () {
      c.checkLogin(phone: '', password: '');
      expect(c.checkLogin(phone: '+77001112233', password: '12345678'), isTrue);
    });
  });

  group('VerifyFormCubit', () {
    late VerifyFormCubit c;
    setUp(() => c = VerifyFormCubit());

    test('пустой код невалиден', () => expect(c.checkForm(''), isFalse));
    test('код из 5 цифр невалиден', () => expect(c.checkForm('12345'), isFalse));
    test('код из 6 цифр валиден', () {
      expect(c.checkForm('123456'), isTrue);
      expect(c.state.pincode.value, '123456');
    });
    test('countTry растёт', () {
      c.checkForm('1');
      c.checkForm('123456');
      expect(c.state.countTry, 2);
    });
  });

  group('RegisterUserFormCubit', () {
    late RegisterUserFormCubit c;
    setUp(() => c = RegisterUserFormCubit());
    bool check(
            {String name = 'Иван',
            String phone = '+77001112233',
            String password = '12345678',
            String? confirm,
            int? city = 1}) =>
        c.checkRegisterForm(
            name: name,
            phone: phone,
            password: password,
            passwordConfirmation: confirm ?? password,
            city: city);

    test('все поля верны', () => expect(check(), isTrue));
    test('пустое имя', () {
      expect(check(name: ''), isFalse);
      expect(c.state.name.isValid, isFalse);
    });
    test('пустой телефон', () => expect(check(phone: ''), isFalse));
    test('короткий пароль', () => expect(check(password: '123'), isFalse));
    test('пароли не совпадают', () {
      expect(check(confirm: 'другой-пароль'), isFalse);
      expect(c.state.passwordConfirmation.isValid, isFalse);
    });
    test('город не выбран', () {
      expect(check(city: null), isFalse);
      expect(c.state.city.isValid, isFalse);
    });
    test('после ошибки исправление проходит', () {
      check(name: '');
      expect(check(), isTrue);
      expect(c.state.countTry, 2);
    });
    test('сразу после создания форма не валидна', () {
      expect(c.state.status, isFalse);
    });
  });

  group('RegisterStoreFormCubit', () {
    late RegisterStoreFormCubit c;
    setUp(() => c = RegisterStoreFormCubit());
    bool check({
      String name = 'Магазин',
      String bin = '123456789012',
      bool withCity = true,
      bool withType = true,
      List<ContactModel>? contacts,
    }) =>
        c.checkRegisterForm(
          name: name,
          fullAddress: '',
          bin: bin,
          city: withCity ? city : null,
          type: withType ? CompanyTypeModel(id: 1, name: 'ТОО') : null,
          contacts: contacts ?? [contactOk],
        );

    test('все поля верны', () => expect(check(), isTrue));
    test('БИН короче 12 цифр', () => expect(check(bin: '12345'), isFalse));
    test('БИН длиннее 12 цифр', () => expect(check(bin: '1234567890123'), isFalse));
    test('нет города', () => expect(check(withCity: false), isFalse));
    // Тип убран из формы: бэкенд его не хранит.
    test('тип компании не обязателен', () => expect(check(withType: false), isTrue));
    test('нет контактов', () => expect(check(contacts: []), isFalse));
    test('телефон-контакт без имени невалиден', () {
      final bad = ContactModel(
          type: ContactType.phone, value: '+77001112233', contactName: '');
      expect(check(contacts: [bad]), isFalse);
    });
  });

  group('RegisterExecutorFormCubit', () {
    late RegisterExecutorFormCubit c;
    setUp(() => c = RegisterExecutorFormCubit());
    bool check(
            {String name = 'Иван',
            String bin = '123456789012',
            List<CategoryModel>? services}) =>
        c.checkRegisterForm(
            name: name,
            fullAddress: '',
            bin: bin,
            services: services ?? [category]);

    test('все поля верны', () => expect(check(), isTrue));
    test('пустое имя', () => expect(check(name: ''), isFalse));
    test('неверный БИН', () => expect(check(bin: '1'), isFalse));
    test('нет услуг', () => expect(check(services: []), isFalse));
    test('countTry растёт', () {
      check(name: '');
      check();
      expect(c.state.countTry, 2);
    });
  });

  group('ChangeExecutorFormCubit', () {
    late ChangeExecutorFormCubit c;
    setUp(() => c = ChangeExecutorFormCubit());

    test('имя и услуги заданы: валидно, БИН не нужен', () {
      expect(
          c.checkChangeForm(name: 'Иван', fullAddress: '', services: [category]),
          isTrue);
    });
    test('пустое имя', () {
      expect(c.checkChangeForm(name: '', fullAddress: '', services: [category]),
          isFalse);
    });
    test('нет услуг', () {
      expect(c.checkChangeForm(name: 'Иван', fullAddress: '', services: []),
          isFalse);
      expect(c.state.services.isValid, isFalse);
    });
    test('countTry растёт', () {
      c.checkChangeForm(name: '', fullAddress: '', services: []);
      expect(c.state.countTry, 1);
    });
  });

  group('ChangeStoreFormCubit', () {
    late ChangeStoreFormCubit c;
    setUp(() => c = ChangeStoreFormCubit());
    bool check({String name = 'Магазин', bool withCity = true, List<ContactModel>? contacts}) =>
        c.checkChangeForm(
            name: name,
            fullAddress: '',
            city: withCity ? city : null,
            contacts: contacts ?? [contactOk]);

    test('все поля верны, БИН не нужен', () => expect(check(), isTrue));
    test('пустое название', () => expect(check(name: ''), isFalse));
    test('нет города', () => expect(check(withCity: false), isFalse));
    test('нет контактов', () => expect(check(contacts: []), isFalse));
    test('сайт без значения невалиден', () {
      final bad = ContactModel(type: ContactType.site, value: '');
      expect(check(contacts: [bad]), isFalse);
    });
  });
}
