import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/request/params/index/advert_index_request_params.dart';
import 'package:megaladon/data/models/request/params/index/order_index_request_params.dart';
import 'package:megaladon/data/models/request/params/index/store_index_request_params.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/screens/advert/main/advert_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/advert/my/advert_screen_my_cubit.dart';
import 'package:megaladon/logic/screens/orders/main/order_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/store/main/store_screen_main_cubit.dart';

import 'net.dart';

void main() {
  late FakeNet net;
  setUp(() => net = installNet());

  group('advert main', () {
    const p2 = AdvertIndexRequestParams(rowsPerPage: 2);

    test('загрузка: список попадает в state, status success', () async {
      net.on('GET /adverts', (_) => ok({'list': many(advertJson, 1, 2)}));
      final c = AdvertScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.status, AdverScreenMainStatus.success);
      expect(c.state.adverts.map((a) => a.id), [1, 2]);
      expect(c.state.stock, false);
    });

    test('пустой ответ: пустой список и конец пагинации', () async {
      net.on('GET /adverts', (_) => ok({'list': []}));
      final c = AdvertScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.adverts, isEmpty);
      expect(c.state.stock, true);
      expect(c.state.status, AdverScreenMainStatus.success);
    });

    test('ошибка 500: status error и сообщение сервера', () async {
      net.on('GET /adverts', (_) => err(500, 'Сбой'));
      final c = AdvertScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.status, AdverScreenMainStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('следующая страница дописывается', () async {
      net.on('GET /adverts', (o) {
        final s = o.queryParameters['startRow'] as int;
        return ok({'list': many(advertJson, s + 1, 2)});
      });
      final c = AdvertScreenMainCubit();
      await c.fetch(params: p2);
      await c.fetch(params: p2.copyWith(startRow: 2));
      expect(c.state.adverts.map((a) => a.id), [1, 2, 3, 4]);
    });

    test('пустая следующая страница = конец, список цел', () async {
      net.on('GET /adverts', (o) => ok({
            'list': o.queryParameters['startRow'] == 0
                ? many(advertJson, 1, 2)
                : []
          }));
      final c = AdvertScreenMainCubit();
      await c.fetch(params: p2);
      await c.fetch(params: p2.copyWith(startRow: 2));
      expect(c.state.adverts.length, 2);
      expect(c.state.stock, true);
    });

    test('refresh после прокрутки сбрасывает на первую страницу', () async {
      net.on('GET /adverts', (o) {
        final s = o.queryParameters['startRow'] as int;
        return ok({'list': many(advertJson, s + 1, 2)});
      });
      final c = AdvertScreenMainCubit();
      await c.fetch(params: p2);
      await c.fetch(params: p2.copyWith(startRow: 2));
      await c.refresh();
      expect(c.state.adverts.map((a) => a.id), [1, 2]);
      expect(c.state.params.startRow, 0);
    });

    test('сетевой обрыв: не висит в loading', () async {
      net.on('GET /adverts', (_) => throw Exception('offline'));
      final c = AdvertScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.status, AdverScreenMainStatus.error);
      expect(c.state.error, isNotNull);
    });
  });

  group('advert my', () {
    const p2 = AdvertIndexRequestParams(rowsPerPage: 2);

    test('гость: ничего не грузится', () async {
      final c = AdvertScreenMyCubit(AuthBloc());
      expect(c.state.adverts, isEmpty);
      expect(net.calls, isEmpty);
    });

    test('мои объявления: загрузка и ошибка', () async {
      net.on('GET /adverts/my', (_) => ok({'list': many(advertJson, 1, 1)}));
      final c = AdvertScreenMyCubit(AuthBloc());
      await c.fetch(params: p2);
      expect(c.state.adverts.length, 1);
      net.on('GET /adverts/my', (_) => err(500, 'Сбой'));
      await c.fetch(params: p2);
      expect(c.state.status, AdverScreenMyMainStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('пагинация дописывает, refresh сбрасывает', () async {
      net.on('GET /adverts/my', (o) {
        final s = o.queryParameters['startRow'] as int;
        return ok({'list': many(advertJson, s + 1, 2)});
      });
      final c = AdvertScreenMyCubit(AuthBloc());
      await c.fetch(params: p2);
      await c.fetch(params: p2.copyWith(startRow: 2));
      expect(c.state.adverts.length, 4);
      await c.refresh();
      expect(c.state.adverts.map((a) => a.id), [1, 2]);
    });
  });

  group('order main', () {
    const p2 = OrderIndexRequestParams(rowsPerPage: 2);

    test('загрузка списка заказов', () async {
      net.on('GET /order', (_) => ok({'list': many(orderJson, 1, 2)}));
      final c = OrderScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.status, OrderScreenMainStatus.success);
      expect(c.state.orders.map((o) => o.id), [1, 2]);
    });

    test('пустой список = конец', () async {
      net.on('GET /order', (_) => ok({'list': []}));
      final c = OrderScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.orders, isEmpty);
      expect(c.state.stock, true);
    });

    test('ошибка сервера: status error, не висит в loading', () async {
      net.on('GET /order', (_) => err(500, 'Сбой'));
      final c = OrderScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
      expect(c.state.status, OrderScreenMainStatus.error);
    });

    test('повторный fetch после ошибки работает', () async {
      net.on('GET /order', (_) => err(500, 'Сбой'));
      final c = OrderScreenMainCubit();
      await c.fetch(params: p2);
      net.on('GET /order', (_) => ok({'list': many(orderJson, 1, 2)}));
      await c.fetch(params: p2);
      expect(c.state.status, OrderScreenMainStatus.success);
      expect(c.state.error, isNull);
    });

    test('следующая страница дописывается, refresh сбрасывает', () async {
      net.on('GET /order', (o) {
        final s = o.queryParameters['startRow'] as int;
        return ok({'list': many(orderJson, s + 1, 2)});
      });
      final c = OrderScreenMainCubit();
      await c.fetch(params: p2);
      await c.fetch(params: p2.copyWith(startRow: 2));
      expect(c.state.orders.length, 4);
      await c.refresh();
      expect(c.state.params.startRow, 0);
      expect(c.state.orders.first.id, 1);
      expect(c.state.orders.length, 2);
    });

    test('смена фильтров сбрасывает startRow', () {
      final c = OrderScreenMainCubit();
      c.changeParams(const OrderIndexRequestParams(startRow: 30));
      expect(c.state.params.startRow, 0);
    });
  });

  group('store main', () {
    const p2 = StoreIndexRequestParams(rowsPerPage: 2);

    test('загрузка и пустой список', () async {
      net.on('GET /store', (_) => ok({'list': many(storeJson, 1, 2)}));
      final c = StoreScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.stores.length, 2);
      net.on('GET /store', (_) => ok({'list': []}));
      await c.fetch(params: p2);
      expect(c.state.stores, isEmpty);
      expect(c.state.stock, true);
    });

    test('ошибка: status error с сообщением', () async {
      net.on('GET /store', (_) => err(503, 'Недоступно'));
      final c = StoreScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.status, StoreScreenMainStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('страница дописывается, refresh сбрасывает', () async {
      net.on('GET /store', (o) {
        final s = o.queryParameters['startRow'] as int;
        return ok({'list': many(storeJson, s + 1, 2)});
      });
      final c = StoreScreenMainCubit();
      await c.fetch(params: p2);
      await c.fetch(params: p2.copyWith(startRow: 2));
      expect(c.state.stores.length, 4);
      await c.refresh();
      expect(c.state.stores.map((s) => s.id), [1, 2]);
    });
  });
}
