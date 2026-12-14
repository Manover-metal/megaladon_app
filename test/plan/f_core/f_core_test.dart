import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart' hide Parser;
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/constants/legal_urls.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/core/dio/interceptors/error_interceptors.dart';
import 'package:megaladon/core/fb_notification/push_route.dart';
import 'package:megaladon/core/get.dart';
import 'package:megaladon/core/locale_storage/locale_storage.dart';
import 'package:megaladon/core/utils/contact_access.dart';
import 'package:megaladon/core/utils/parser.dart';
import 'package:megaladon/core/utils/phone_format.dart';
import 'package:megaladon/data/models/user_model.dart';
import 'package:megaladon/data/repositories/price_controller.dart';
import 'package:megaladon/logic/locale/locale_cubit.dart';
import 'package:megaladon/logic/theme/theme_cubit.dart';

class _Storage extends LocaleStorage {
  final Map<String, String> values = {};
  @override
  Future<String?> getString(String key) async => values[key];
  @override
  Future<void> setString(String key, String value) async => values[key] = value;
  @override
  Future<bool?> getBool(String key) async => null;
  @override
  Future<void> setBool(String key, bool value) async {}
  @override
  Future<void> remove(String key) async => values.remove(key);
}

class _Adapter implements HttpClientAdapter {
  final List<RequestOptions> seen = [];
  int status = 200;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    seen.add(options);
    return ResponseBody.fromString('{}', status,
        headers: {Headers.contentTypeHeader: ['application/json']});
  }

  @override
  void close({bool force = false}) {}
}

UserModel _user(int id,
        {bool deleted = false, bool blockedMe = false}) =>
    UserModel(
        id: id,
        name: 'u$id',
        countOrders: null,
        phone: null,
        photo: null,
        city: null,
        executor: null,
        store: null,
        isDeleted: deleted,
        blockedMe: blockedMe);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _Adapter adapter;
  late _Storage storage;

  setUp(() async {
    dotenv.loadFromString(
        isOptional: true, mergeWith: {'BASE_URL': 'https://example.test/api'});
    ApiService.initialize();
    adapter = _Adapter();
    ApiService.I.httpClientAdapter = adapter;
    ApiService.auth.token = null;
    ApiService.setLocale(const Locale('ru'));
    storage = _Storage();
    await getItApp.reset();
    getItApp.registerSingleton<LocaleStorage>(storage);
  });

  group('Parser', () {
    test('toInt: строка с разделителями и дробью', () {
      expect(Parser.toInt('1,234'), 1234);
      expect(Parser.toInt('12.7'), 12);
    });
    test('toInt: мусор и null дают 0', () {
      expect(Parser.toInt('abc'), 0);
      expect(Parser.toInt(null), 0);
    });
    test('toInt: double усекается', () => expect(Parser.toInt(5.9), 5));
    test('toDouble: число-строка с запятой', () {
      expect(Parser.toDouble('1,234.5'), 1234.5);
      expect(Parser.toDouble('x'), 0);
    });
    test('toDouble: int и null', () {
      expect(Parser.toDouble(3), 3.0);
      expect(Parser.toDouble(null), 0);
    });
    test('toPrice: неразрывный пробел между разрядами', () {
      expect(Parser.toPrice(20000), '20 000');
      expect(Parser.toPrice('1500.9'), '1 500');
    });
    test('toPrice: null показывается как 0', () {
      expect(Parser.toPrice(null), '0');
    });
    test('toDate: ISO превращается в dd.MM.yyyy', () {
      final d = DateTime(2026, 9, 12, 10, 33);
      expect(Parser.toDate(d.toIso8601String()), '12.09.2026');
    });
    test('toDate: не строка или мусор — null', () {
      expect(Parser.toDate(5), isNull);
      expect(Parser.toDate('не дата'), isNull);
    });
  });

  group('PhoneFormat', () {
    test('пустая строка остаётся пустой, маска — точки', () {
      expect(PhoneFormat.pretty(''), '');
      expect(PhoneFormat.masked(''), '··· ·· ··');
    });
    test('11 цифр, но не с 7/8 — как есть', () {
      expect(PhoneFormat.pretty('+19012345678'), '+19012345678');
      expect(PhoneFormat.masked('+19012345678'), '··· ·· ··');
    });
    test('маска для номера на 8', () {
      expect(PhoneFormat.masked('87012345678'), '+7 701 ··· ·· ··');
    });
  });

  group('ContactAccess', () {
    test('нет автора важнее гостя', () {
      expect(resolveContactAccess(viewer: null, author: null),
          ContactAccess.unavailable);
    });
    test('удалённый автор — недоступен даже для зрителя', () {
      expect(
          resolveContactAccess(viewer: _user(1), author: _user(2, deleted: true)),
          ContactAccess.unavailable);
    });
    test('isBlocked только для блокировок', () {
      expect(ContactAccess.blockedByMe.isBlocked, isTrue);
      expect(ContactAccess.blockedMe.isBlocked, isTrue);
      expect(ContactAccess.signIn.isBlocked, isFalse);
      expect(ContactAccess.allowed.isBlocked, isFalse);
    });
  });

  group('push_route', () {
    test('неизвестный тип без order_id — без навигации', () {
      expect(routeForPushData({'type': 'something_new', 'foo': 'bar'}), isNull);
    });
    test('дробный и пустой order_id игнорируются', () {
      expect(routeForPushData({'order_id': '4.5'}), isNull);
      expect(routeForPushData({'order_id': ''}), isNull);
    });
    test('order_id с мусорным типом (список) не падает', () {
      expect(routeForPushData({'order_id': [1]}), isNull);
    });
  });

  group('legal_urls', () {
    final all = [
      userAgreementUrl,
      privacyPolicyUrl,
      publicOfferUrl,
      subscriptionTermsUrl,
      accountDeletionUrl,
      supportUrl,
    ];
    test('все ссылки https на manovermetal.kz/legal', () {
      for (final u in all) {
        expect(u, startsWith('https://manovermetal.kz/legal/'));
      }
    });
    test('ссылки различаются', () => expect(all.toSet().length, all.length));
  });

  group('PriceController', () {
    test('activate/deactivate — POST на свой id', () async {
      final c = PriceController();
      await c.activatePrice(7);
      await c.deactivatePrice(7);
      expect(adapter.seen.map((o) => '${o.method} ${o.path}'),
          ['POST /store/price/7/activate', 'POST /store/price/7/deactivate']);
    });
    test('delete — DELETE /store/price/{id}/delete', () async {
      await PriceController().delete(3);
      expect(adapter.seen.single.method, 'DELETE');
      expect(adapter.seen.single.path, '/store/price/3/delete');
    });
    test('addPrice шлёт FormData на /store/price', () async {
      await PriceController().addPrice(FormData.fromMap({'price': '10'}));
      expect(adapter.seen.single.path, '/store/price');
      expect(adapter.seen.single.data, isA<FormData>());
    });
  });

  group('интерцепторы', () {
    test('токен ставится как Bearer', () async {
      ApiService.auth.token = 'abc';
      await ApiService.I.get('/x');
      expect(adapter.seen.single.headers['Authorization'], 'Bearer abc');
    });
    test('гость — без Authorization', () async {
      await ApiService.I.get('/x');
      expect(adapter.seen.single.headers.containsKey('Authorization'), isFalse);
    });
    test('Accept-Language следует за локалью', () async {
      await ApiService.I.get('/x');
      ApiService.setLocale(const Locale('kk'));
      await ApiService.I.get('/x');
      expect(adapter.seen.map((o) => o.headers['Accept-Language']),
          ['ru', 'kk']);
    });
    test('ErrorInterceptor пропускает ошибку дальше без изменений', () async {
      adapter.status = 500;
      final dio = Dio()
        ..httpClientAdapter = adapter
        ..interceptors.add(ErrorInterceptor());
      await expectLater(
          dio.get('https://example.test/x'),
          throwsA(isA<DioException>()
              .having((e) => e.response?.statusCode, 'status', 500)));
    });
  });

  group('LocaleCubit', () {
    test('по умолчанию ru', () => expect(LocaleCubit().state, const Locale('ru')));
    test('change сохраняет код и меняет заголовок', () async {
      final c = LocaleCubit();
      c.change(const Locale('kk'));
      expect(storage.values['locale'], 'kk');
      await ApiService.I.get('/x');
      expect(adapter.seen.single.headers['Accept-Language'], 'kk');
      expect(c.state, const Locale('kk'));
    });
    test('сохранённая локаль подхватывается при старте', () async {
      storage.values['locale'] = 'en';
      final c = LocaleCubit();
      await pumpEventQueue();
      expect(c.state, const Locale('en'));
    });
  });

  group('ThemeCubit', () {
    test('по умолчанию тёмная', () => expect(ThemeCubit().state, ThemeMode.dark));
    test('change сохраняет режим', () {
      final c = ThemeCubit()..change(ThemeMode.light);
      expect(storage.values['theme_mode'], 'light');
      expect(c.state, ThemeMode.light);
    });
    test('сохранённый system и неизвестное значение', () async {
      storage.values['theme_mode'] = 'system';
      final a = ThemeCubit();
      await pumpEventQueue();
      expect(a.state, ThemeMode.system);
      storage.values['theme_mode'] = 'bogus';
      final b = ThemeCubit()..emit(ThemeMode.light);
      await pumpEventQueue();
      expect(b.state, ThemeMode.dark);
    });
  });
}
