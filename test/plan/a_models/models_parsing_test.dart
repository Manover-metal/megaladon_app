import 'package:flutter/widgets.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/auth/auth_model.dart';
import 'package:megaladon/data/models/category_model.dart' as legacy;
import 'package:megaladon/data/models/dictionary/address_service_model.dart';
import 'package:megaladon/data/models/dictionary/category_model.dart';
import 'package:megaladon/data/models/dictionary/city_model.dart';
import 'package:megaladon/data/models/dictionary/company_type_model.dart';
import 'package:megaladon/data/models/dictionary/file_model.dart';
import 'package:megaladon/data/models/dictionary/store_type_model.dart';
import 'package:megaladon/data/models/dictionary/subscribe_model.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/models/offer_model.dart';
import 'package:megaladon/data/models/order_badges_model.dart';
import 'package:megaladon/data/models/order_details_model.dart';
import 'package:megaladon/data/models/order_model.dart';
import 'package:megaladon/data/models/request/index_period_enum.dart';
import 'package:megaladon/data/models/request/order_index_sort_enum.dart';
import 'package:megaladon/data/models/request/params/create/message_create_request_params.dart';
import 'package:megaladon/data/models/request/params/create/offer_create_request_params.dart';
import 'package:megaladon/data/models/request/params/create/order_create_request_params.dart';
import 'package:megaladon/data/models/request/params/index/advert_index_request_params.dart';
import 'package:megaladon/data/models/request/params/index/message_index_request_params.dart';
import 'package:megaladon/data/models/request/params/index/order_index_request_params.dart';
import 'package:megaladon/data/models/request/params/index/store_index_request_params.dart';
import 'package:megaladon/data/models/request/params/register/register_user_request_params.dart';
import 'package:megaladon/data/models/support_ticket_model.dart';
import 'package:megaladon/data/models/user_model.dart';

DioException _err(dynamic data) => DioException(
      requestOptions: RequestOptions(path: '/'),
      response: Response(requestOptions: RequestOptions(path: '/'), data: data),
    );

Map<String, dynamic> _card([Map<String, dynamic> extra = const {}]) => {
      'id': 1,
      'title': 'Заказ',
      'description': 'Описание',
      'count_offers': 0,
      'created_at': '20.09.2026',
      'status': 'Активен',
      'status_code': 2,
      ...extra,
    };

Map<String, dynamic> _offer([Map<String, dynamic> extra = const {}]) => {
      'id': 5,
      'price': '1500.50',
      'date': '01.01.2027',
      ...extra,
    };

Map<String, String> _fields(FormData d) =>
    {for (final e in d.fields) e.key: e.value};

void main() {
  group('ErrorModel', () {
    test('errors списком', () {
      expect(ErrorModel.parseDio(_err({'errors': ['a', 'b']})).messages,
          ['a', 'b']);
    });
    test('errors картой со списками (422)', () {
      final m = ErrorModel.parseDio(_err({
        'errors': {
          'phone': ['x', 'y'],
          'name': ['z']
        }
      }));
      expect(m.messages, ['x', 'y', 'z']);
    });
    test('errors картой со строками', () {
      expect(ErrorModel.parseDio(_err({'errors': {'a': 'oops'}})).messages,
          ['oops']);
    });
    test('пустая карта errors падает на message', () {
      expect(
          ErrorModel.parseDio(_err({'errors': {}, 'message': 'm'})).messages,
          ['m']);
    });
    test('только message', () {
      expect(ErrorModel.parseDio(_err({'message': 'Нет доступа'})).messages,
          ['Нет доступа']);
    });
    test('нет response -> «нет связи», локализовано', () {
      final e = DioException(requestOptions: RequestOptions(path: '/'));
      expect(ErrorModel.parseDio(e).messages,
          [lookupAppLocalizations(const Locale('ru')).network_error]);
    });
    test('строковое тело (html) -> неизвестная ошибка без падения', () {
      expect(ErrorModel.parseDio(_err('<html>502</html>')).messages,
          [lookupAppLocalizations(const Locale('ru')).unknown_error]);
    });
    test('errors со списком не строк не падает', () {
      expect(ErrorModel.parseDio(_err({'errors': [1, 2]})).messages,
          isNotEmpty);
    });
  });

  group('SupportTicketModel', () {
    final base = {'id': 1, 'created_at': '2026-12-01T10:00:00Z'};
    test('полный JSON', () {
      final t = SupportTicketModel.fromJson({
        ...base,
        'message': 'Привет',
        'attachments': ['a.png'],
        'status': 'answered',
        'admin_reply': 'ok',
        'replied_at': '2026-12-02T10:00:00Z',
      });
      expect(t.status, SupportTicketStatus.answered);
      expect(t.attachments, ['a.png']);
      expect(t.adminReply, 'ok');
      expect(t.repliedAt, isNotNull);
    });
    test('неизвестный статус -> open', () {
      expect(SupportTicketModel.fromJson({...base, 'status': 'zzz'}).status,
          SupportTicketStatus.open);
    });
    test('null message и attachments -> пусто', () {
      final t = SupportTicketModel.fromJson({...base, 'message': null});
      expect(t.message, '');
      expect(t.attachments, isEmpty);
    });
    test('битая дата ответа -> null', () {
      expect(
          SupportTicketModel.fromJson({...base, 'replied_at': 'не дата'})
              .repliedAt,
          isNull);
    });
    test('битая created_at не роняет парсер', () {
      expect(
          SupportTicketModel.fromJson({'id': 2, 'created_at': 'x'}).id, 2);
    });
  });

  group('OrderBadges', () {
    test('нормальный ответ', () {
      final b = OrderBadges.parse({
        'badges': {'my': 2, 'responded': 3}
      });
      expect(b.total, 5);
    });
    test('null -> empty', () {
      expect(OrderBadges.parse(null), OrderBadges.empty);
    });
    test('badges не карта -> empty', () {
      expect(OrderBadges.parse({'badges': 5}), OrderBadges.empty);
    });
    test('нет поля responded -> 0', () {
      expect(OrderBadges.parse({'badges': {'my': 4}}).responded, 0);
    });
    test('числа-дробные приводятся к int', () {
      expect(OrderBadges.parse({'badges': {'my': 2.0}}).my, 2);
    });
    test('числа строкой -> 0 без падения', () {
      expect(OrderBadges.parse({'badges': {'my': '7'}}).my, 0);
    });
  });

  group('OrderDetailsModel', () {
    test('без my_offer_id -> null', () {
      final d = OrderDetailsModel.fromJson({'order': _card()});
      expect(d.myOfferId, isNull);
      expect(d.order.id, 1);
    });
    test('с my_offer_id', () {
      final d = OrderDetailsModel.fromJson({'order': _card(), 'my_offer_id': 9});
      expect(d.myOfferId, 9);
    });
  });

  group('UserModel', () {
    final base = {'id': 1, 'name': 'Иван'};
    test('минимальный JSON', () {
      final u = UserModel.fromJson(base);
      expect(u.phone, isNull);
      expect(u.city, isNull);
      expect(u.isDeleted, isFalse);
      expect(u.blockedByMe, isFalse);
    });
    test('photo_url в приоритете над image_url', () {
      expect(
          UserModel.fromJson({...base, 'photo_url': 'a', 'image_url': 'b'})
              .photo,
          'a');
    });
    test('fallback на image_url', () {
      expect(UserModel.fromJson({...base, 'image_url': 'b'}).photo, 'b');
    });
    test('флаги блокировки и удаления', () {
      final u = UserModel.fromJson(
          {...base, 'is_deleted': true, 'blocked_by_me': true, 'blocked_me': true});
      expect([u.isDeleted, u.blockedByMe, u.blockedMe], [true, true, true]);
    });
    test('город и created_at разбираются', () {
      final u = UserModel.fromJson({
        ...base,
        'city': {'id': 3, 'title': 'Алматы'},
        'created_at': '2026-01-02T03:04:05Z',
      });
      expect(u.city!.name, 'Алматы');
      expect(u.createdAt!.year, 2026);
    });
    test('битая created_at -> null', () {
      expect(UserModel.fromJson({...base, 'created_at': 'x'}).createdAt,
          isNull);
    });
    test('toJson не теряет ключи и кладёт город', () {
      final u = UserModel.fromJson({
        ...base,
        'phone': '+77001112233',
        'city': {'id': 3, 'title': 'А'},
      });
      final j = u.toJson();
      expect(j['phone'], '+77001112233');
      expect(j['city'], {'id': 3, 'title': 'А'});
    });
    test('name null не роняет парсер', () {
      expect(() => UserModel.fromJson({'id': 1, 'name': null}), returnsNormally);
    });
  });

  group('AuthModel', () {
    test('токен и refresh', () {
      final a = AuthModel.fromJson({'token': 't', 'refresh_token': 'r'});
      expect(a.toJson(), {'token': 't', 'refresh_token': 'r'});
    });
    test('без refresh_token -> null', () {
      expect(AuthModel.fromJson({'token': 't'}).refreshToken, isNull);
    });
    test('copyWith меняет только переданное', () {
      final a = AuthModel(token: 't', refreshToken: 'r').copyWith(token: 'n');
      expect([a.token, a.refreshToken], ['n', 'r']);
    });
    test('token null не роняет парсер', () {
      expect(() => AuthModel.fromJson({'token': null}), returnsNormally);
    });
  });

  group('Справочники', () {
    test('CityModel: title приоритетнее, name как запасной', () {
      expect(CityModel.fromJson({'id': 1, 'name': 'N'}).name, 'N');
      expect(CityModel.fromJson({'id': 1, 'title': 'T', 'name': 'N'}).name, 'T');
    });
    test('CityModel без названия не падает', () {
      expect(() => CityModel.fromJson({'id': 1}), returnsNormally);
    });
    test('CityModel.listFromJson пустой список', () {
      expect(CityModel.listFromJson([]), isEmpty);
    });
    test('CityModel toJson использует title', () {
      expect(CityModel(id: 2, name: 'Х').toJson(), {'id': 2, 'title': 'Х'});
    });
    test('CompanyType: name, title, пусто', () {
      expect(CompanyTypeModel.fromJson({'id': 1, 'title': 'T'}).name, 'T');
      expect(CompanyTypeModel.fromJson({'id': 1}).name, '');
    });
    test('StoreType: не карта -> null', () {
      expect(StoreTypeModel.fromJsonOrNull(null), isNull);
      expect(StoreTypeModel.fromJsonOrNull('x'), isNull);
    });
    test('StoreType: id строкой -> null, title как name', () {
      expect(StoreTypeModel.fromJsonOrNull({'id': '1', 'name': 'a'}), isNull);
      expect(StoreTypeModel.fromJsonOrNull({'id': 1, 'title': 'Склад'})!.name,
          'Склад');
    });
    test('FileModel: имя из url, toJson', () {
      final f = FileModel.fromJson(
          {'id': 1, 'url': 'http://x/y/doc.pdf', 'active': true});
      expect(f.name, 'doc.pdf');
      expect(f.toJson(), {'id': 1, 'url': 'http://x/y/doc.pdf', 'active': true});
    });
    test('FileModel.listFromJson пустой', () {
      expect(FileModel.listFromJson([]), isEmpty);
    });
    test('FileModel без active не падает', () {
      expect(() => FileModel.fromJson({'id': 1, 'url': 'a/b.png'}),
          returnsNormally);
    });
    test('AddressService: name null', () {
      expect(AddressServiceModel.fromJson({'id': 1}).name, isNull);
    });
    test('Category: title/name, вложенные child', () {
      final c = CategoryModel.fromJson({
        'id': 1,
        'title': 'Корень',
        'child': [
          {'id': 2, 'name': 'Лист'}
        ],
      });
      expect(c.isLeaf, isFalse);
      expect(c.children.single.name, 'Лист');
      expect(c.children.single.isLeaf, isTrue);
    });
    test('Category без id и названия -> nothing/пусто', () {
      final c = CategoryModel.fromJson({});
      expect(c.id, CategoryModel.nothing.id);
      expect(c.name, '');
    });
    test('Category child=null -> лист', () {
      expect(CategoryModel.fromJson({'id': 1, 'child': null}).isLeaf, isTrue);
    });
    test('старая CategoryModel читает id и name', () {
      final c = legacy.CategoryModel.fromJson({'id': 4, 'name': 'К'});
      expect([c.id, c.name], [4, 'К']);
    });
    test('SubscribeType: неизвестное значение -> store', () {
      expect(SubscribeType.parse('zzz'), SubscribeType.store);
      expect(SubscribeType.parse(null), SubscribeType.store);
      expect(SubscribeType.parse('executor'), SubscribeType.executor);
    });
    test('platformName', () {
      expect(platformName(TargetPlatform.iOS), 'ios');
      expect(platformName(TargetPlatform.android), 'android');
    });
  });

  group('OfferModel', () {
    test('цена строкой и тип по умолчанию', () {
      final o = OfferModel.fromJsonMini(_offer());
      expect(o.price, 1500.5);
      expect(o.priceType, OfferPriceType.total);
    });
    test('неизвестный price_type -> total', () {
      expect(OfferPriceType.fromApi('weird'), OfferPriceType.total);
      expect(OfferPriceType.fromApi(null), OfferPriceType.total);
      expect(OfferPriceType.fromApi('per_unit'), OfferPriceType.perUnit);
    });
    test('comment или description', () {
      expect(OfferModel.fromJsonMini(_offer({'description': 'd'})).comment, 'd');
      expect(OfferModel.fromJsonMini(_offer({'comment': 'c'})).comment, 'c');
      expect(OfferModel.fromJsonMini(_offer()).comment, isNull);
    });
    test('expired_at: прошлое -> истёк, битая строка -> не истёк', () {
      expect(
          OfferModel.fromJsonFull(_offer({'expired_at': '2020-01-01T00:00:00Z'}))
              .isExpired,
          isTrue);
      expect(
          OfferModel.fromJsonFull(_offer({'expired_at': 'мусор'})).isExpired,
          isFalse);
      expect(OfferModel.fromJsonFull(_offer()).isExpired, isFalse);
    });
    test('price null -> 0', () {
      expect(OfferModel.fromJsonMini(_offer({'price': null})).price, 0);
    });
    test('listFromJsonMini', () {
      expect(OfferModel.listFromJsonMini([_offer(), _offer({'id': 6})]).length, 2);
      expect(OfferModel.listFromJsonMini([]), isEmpty);
    });
  });

  group('OrderModel', () {
    test('цена и сроки числами-строками', () {
      final o = OrderModel.fromJsonMini(
          _card({'price_max': '25000.00', 'execution_days': '7'}));
      expect(o.priceMax, 25000);
      expect(o.executionDays, 7);
    });
    test('price_max null -> без цены (договорная)', () {
      final o = OrderModel.fromJsonMini(_card({'price_max': null}));
      expect(o.priceMax, isNull);
      expect(o.priceMaxText, isNull);
    });
    test('price_max 0 -> текста цены нет', () {
      expect(OrderModel.fromJsonMini(_card({'price_max': 0})).priceMaxText,
          isNull);
    });
    test('description null -> пустая строка', () {
      expect(OrderModel.fromJsonMini(_card({'description': null})).description,
          '');
    });
    test('нет status_code -> nothing', () {
      final c = _card()..remove('status_code');
      expect(OrderModel.fromJsonMini(c).status, OrderStatus.nothing);
    });
    test('неизвестный status_code -> безопасный дефолт', () {
      expect(OrderModel.fromJsonMini(_card({'status_code': 99})).status,
          OrderStatus.nothing);
    });
    test('city без id игнорируется', () {
      expect(
          OrderModel.fromJsonMini(_card({'city': {'id': null}})).city, isNull);
    });
    test('new_offers_count дробный и hasUpdates', () {
      final o = OrderModel.fromJsonMini(_card({'new_offers_count': 2.0}));
      expect(o.newOffersCount, 2);
      expect(o.hasUpdates, isTrue);
    });
  });

  group('OrderIndexRequestParams.toData', () {
    test('по умолчанию без null-ключей и со статусами', () {
      final d = const OrderIndexRequestParams().toData();
      expect(d.containsValue(null), isFalse);
      expect(d.containsKey('city_id'), isFalse);
      expect(d.containsKey('q'), isFalse);
      expect(d['desc'], 1);
      expect(d['without_offers'], 0);
      expect(d['statuses'], [2, 3, 4]);
      expect(d['sortBy'], 'id');
      expect(d['last'], 'allTime');
    });
    test('все фильтры попадают в карту', () {
      final d = OrderIndexRequestParams(
        city: CityModel(id: 3, name: 'x'),
        category: CategoryModel(id: 8, name: 'k'),
        query: 'abc',
        priceMin: 10,
        priceMax: 20,
        executionDaysMax: 5,
        withoutOffers: true,
        userId: 42,
        sort: OrderIndexSort.price_max,
        last: IndexPeriod.last7day,
        desc: false,
      ).toData();
      expect(d['city_id'], 3);
      expect(d['category'], 8);
      expect(d['q'], 'abc');
      expect(d['price_min'], 10);
      expect(d['price_max'], 20);
      expect(d['execution_days_max'], 5);
      expect(d['without_offers'], 1);
      expect(d['user_id'], 42);
      expect(d['sortBy'], 'price_max');
      expect(d['last'], 'last7day');
      expect(d['desc'], 0);
    });
    test('категория «nothing» не отправляется', () {
      final d = OrderIndexRequestParams(category: CategoryModel.nothing).toData();
      expect(d.containsKey('category'), isFalse);
    });
    test('copyWithNull сбрасывает город и обрезает query', () {
      final p = OrderIndexRequestParams(city: CityModel(id: 1, name: 'x'))
          .copyWithNull(query: '  ');
      expect(p.city, isNull);
      expect(p.query, isNull);
      expect(p.copyWithNull(query: ' ab ').query, 'ab');
    });
    test('copyWith сохраняет фильтры', () {
      final p = const OrderIndexRequestParams(query: 'q', priceMax: 5)
          .copyWith(startRow: 15);
      expect([p.startRow, p.query, p.priceMax], [15, 'q', 5]);
    });
    test('пустой список статусов отдаётся пустым списком', () {
      final d = const OrderIndexRequestParams(statuses: []).toData();
      expect(d['statuses'], isEmpty);
    });
  });

  group('Прочие params.toData', () {
    test('StoreIndex: без null-ключей по умолчанию', () {
      final d = const StoreIndexRequestParams().toData();
      expect(d.containsValue(null), isFalse);
      expect(d['sort'], 'new');
      expect(d['desc'], 0);
    });
    test('StoreIndex: фильтры', () {
      final d = StoreIndexRequestParams(
        city: CityModel(id: 2, name: 'x'),
        name: 'ab',
        ratingMin: 4,
        sort: StoreIndexSort.rating,
      ).toData();
      expect([d['city_id'], d['name'], d['rating_min'], d['sort']],
          [2, 'ab', 4, 'rating']);
    });
    test('StoreIndex.withFilters: пустое имя -> null и нет ключа', () {
      final p = const StoreIndexRequestParams().withFilters(
          city: null, name: '   ', ratingMin: null, sort: StoreIndexSort.name);
      expect(p.name, isNull);
      expect(p.toData().containsKey('name'), isFalse);
      expect(p.toData()['sort'], 'name');
    });
    test('AdvertIndex: без null-ключей и with_photo', () {
      final d = const AdvertIndexRequestParams().toData();
      expect(d.containsValue(null), isFalse);
      expect(d['with_photo'], 0);
      expect(d['sort'], 'new');
    });
    test('AdvertIndex: user_id и категория', () {
      final d = AdvertIndexRequestParams(
        userId: 5,
        category: CategoryModel(id: 9, name: 'k'),
        withPhoto: true,
        query: 'q',
      ).toData();
      expect([d['user_id'], d['category'], d['with_photo'], d['q']],
          [5, 9, 1, 'q']);
    });
    test('MessageIndex: страница 50, сортировка по id', () {
      expect(MessageIndexRequestParams(30).toData(),
          {'rowsPerPage': 50, 'startRow': 30, 'sortBy': 'id', 'desc': 1});
    });
    test('RegisterUser: карта с city_id', () {
      final d = RegisterUserRequestParams(
        name: 'И',
        phone: '+77001112233',
        password: 'p',
        passwordConfirmation: 'p',
        city: CityModel(id: 4, name: 'x'),
      ).toData();
      expect(d['city_id'], 4);
      expect(d['password_confirmation'], 'p');
      expect(d.length, 5);
    });
    test('OfferCreate: пустой comment не отправляется', () {
      final f = _fields(OfferCreateRequestParams(
              price: 100, cityId: 1, date: '01.01.2027', comment: '')
          .toData());
      expect(f.containsKey('comment'), isFalse);
      expect(f['price_type'], 'total');
      expect(f.containsKey('expired_at'), isFalse);
    });
    test('OfferCreate: comment и тип цены', () {
      final f = _fields(OfferCreateRequestParams(
              price: 100,
              cityId: 1,
              date: 'd',
              comment: 'ok',
              priceType: OfferPriceType.perUnit)
          .toData());
      expect([f['comment'], f['price_type'], f['price']], ['ok', 'per_unit', '100']);
    });
    test('MessageCreate: пустое сообщение не отправляется', () {
      final f = _fields(MessageCreateRequestParams(chatId: 3, message: '').toData());
      expect(f, {'chat_id': '3'});
    });
    test('MessageCreate: файл кладётся в поле file', () {
      final d = MessageCreateRequestParams(
        chatId: 3,
        file: MultipartFile.fromString('x', filename: 'a.txt'),
      ).toData();
      expect(d.files.single.key, 'file');
    });
    // Пустое поле = null на бэке (ConvertEmptyStringsToNull); в update так сбрасывается цена.
    test('OrderCreate: договорная цена уходит пустым price_max', () {
      final d = OrderCreateRequestParams(
        title: 't',
        description: 'd',
        categoryId: 1,
        cityId: 2,
        files: const [],
      ).toData();
      final f = _fields(d);
      expect(f['price_max'] ?? '', isEmpty);
      expect(f['execution_days'] ?? '', isEmpty);
    });
    test('OrderCreate: файлы в files[]', () {
      final d = OrderCreateRequestParams(
        title: 't',
        description: 'd',
        categoryId: 1,
        cityId: 2,
        priceMax: 500,
        files: [MultipartFile.fromString('x', filename: 'a.txt')],
      ).toData();
      expect(d.files.single.key, 'files[]');
      expect(_fields(d)['price_max'], '500');
    });
  });
}
