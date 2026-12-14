import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/enum_form_state.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/form/create/ad/ad_create_form_cubit.dart';
import 'package:megaladon/logic/form/create/offer/create_offer_form_cubit.dart';
import 'package:megaladon/logic/form/create/order/order_create_form_cubit.dart';
import 'package:megaladon/logic/form/create/service/service_create_form_cubit.dart';
import 'package:megaladon/logic/form/update/ad/ad_update_form_cubit.dart';
import 'package:megaladon/logic/form/update/order/order_update_form_cubit.dart';
import 'package:megaladon/logic/form/update/service/service_update_form_cubit.dart';

import 'helpers.dart';

/// Единый вид над разными cubit'ами: check(valid) и submit().
class _Case {
  _Case(this.name, this.make);
  final String name;
  final _Form Function() make;
}

class _Form {
  _Form(this.check, this.submit, this.formState, this.errors, this.close);
  final bool Function(bool valid) check;
  final Future<void> Function() submit;
  final EnumFormState Function() formState;
  final List<String>? Function() errors;
  final Future<void> Function() close;
}

void main() {
  late FakeAdapter api;
  setUp(() => api = setUpFakeApi());

  final cases = <_Case>[
    _Case('создание заказа', () {
      final c = OrderCreateFormCubit(AuthBloc());
      return _Form(
        (v) => c.checkCreate(
            title: v ? 'Заказ' : '',
            description: '',
            priceMax: null,
            executionDays: '3',
            city: city,
            category: category,
            files: const []),
        () async => await c.createFetch(),
        () => c.state.formState,
        () => c.state.error?.messages,
        c.close,
      );
    }),
    _Case('редактирование заказа', () {
      final c = OrderUpdateFormCubit(AuthBloc());
      return _Form(
        (v) => c.checkUpdate(
            title: v ? 'Заказ' : '',
            description: '',
            priceMax: null,
            executionDays: '3',
            city: city,
            category: category,
            files: const []),
        () async => await c.updateFetch(5),
        () => c.state.formState,
        () => c.state.error?.messages,
        c.close,
      );
    }),
    _Case('создание объявления', () {
      final c = AdCreateFormCubit(AuthBloc());
      return _Form(
        (v) => c.checkCreate(
            title: v ? 'Объявление' : '',
            description: '',
            price: null,
            city: city,
            category: category,
            phone: '',
            media: const []),
        () async => await c.createFetch(),
        () => c.state.formState,
        () => c.state.error?.messages,
        c.close,
      );
    }),
    _Case('редактирование объявления', () {
      final c = AdUpdateFormCubit(AuthBloc());
      return _Form(
        (v) => c.checkUpdate(
            title: v ? 'Объявление' : '',
            description: '',
            price: null,
            city: city,
            category: category,
            phone: '',
            media: const []),
        () async => await c.updateFetch(5),
        () => c.state.formState,
        () => c.state.error?.messages,
        c.close,
      );
    }),
    _Case('создание услуги', () {
      final c = ServiceCreateFormCubit(AuthBloc());
      return _Form(
        (v) => c.checkCreate(
            title: v ? 'Услуга' : '',
            description: '',
            price: null,
            city: city,
            categories: [category],
            phone: '',
            media: const []),
        () async => await c.createFetch(),
        () => c.state.formState,
        () => c.state.error?.messages,
        c.close,
      );
    }),
    _Case('редактирование услуги', () {
      final c = ServiceUpdateFormCubit(AuthBloc());
      return _Form(
        (v) => c.checkUpdate(
            title: v ? 'Услуга' : '',
            description: '',
            price: null,
            city: city,
            categories: [category],
            phone: '',
            media: const []),
        () async => await c.updateFetch(5),
        () => c.state.formState,
        () => c.state.error?.messages,
        c.close,
      );
    }),
    _Case('отклик', () {
      final c = CreateOfferFormCubit(AuthBloc());
      return _Form(
        (v) => c.checkCreate(
            description: '', price: v ? 1000 : null, city: city, date: '2026-12-31'),
        () async => await c.createFetch(7),
        () => c.state.formState,
        () => c.state.error?.messages,
        c.close,
      );
    }),
  ];

  for (final k in cases) {
    group(k.name, () {
      late _Form f;
      setUp(() => f = k.make());
      tearDown(() => f.close());

      test('валидные поля: check true', () => expect(f.check(true), isTrue));
      test('невалидные поля: check false', () => expect(f.check(false), isFalse));
      test('до отправки состояние filled', () {
        f.check(true);
        expect(f.formState(), EnumFormState.filled);
      });
      test('успех: статус success, один запрос', () async {
        f.check(true);
        await f.submit();
        expect(f.formState(), EnumFormState.success);
        expect(api.requests.length, 1);
      });
      test('422: статус error и сообщения по полям', () async {
        api.status = 422;
        api.body = {
          'message': 'Validation failed',
          'errors': {
            'title': ['Название обязательно'],
            'city_id': ['Город не найден']
          }
        };
        f.check(true);
        await f.submit();
        expect(f.formState(), EnumFormState.error);
        expect(f.errors(), ['Название обязательно', 'Город не найден']);
      });
      test('500: статус error, не висит в fetch', () async {
        api.status = 500;
        api.body = {'message': 'Server error'};
        f.check(true);
        await f.submit();
        expect(f.formState(), EnumFormState.error);
        expect(f.errors(), ['Server error. Please try again later']);
      });
      test('повторная отправка во время loading не шлёт второй запрос',
          () async {
        api.gate = Completer<void>();
        f.check(true);
        final first = f.submit();
        await Future<void>.delayed(Duration.zero);
        expect(f.formState(), EnumFormState.fetch);
        await f.submit();
        api.gate!.complete();
        await first;
        expect(api.requests.length, 1);
        expect(f.formState(), EnumFormState.success);
      });
    });
  }

  group('ошибка не должна оставаться после успеха', () {
    test('заказ: повтор после 422 очищает error', () async {
      final c = OrderCreateFormCubit(AuthBloc());
      c.checkCreate(
          title: 'З',
          description: '',
          priceMax: null,
          executionDays: '3',
          city: city,
          category: category,
          files: const []);
      api.status = 422;
      api.body = {'message': 'bad'};
      await c.createFetch();
      expect(c.state.error, isNotNull);
      api.status = 200;
      api.body = {'success': true};
      await c.createFetch();
      expect(c.state.formState, EnumFormState.success);
      expect(c.state.error, isNull);
      await c.close();
    });
  });
}
