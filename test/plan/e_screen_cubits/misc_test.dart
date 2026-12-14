import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/request/params/index/service_index_request_params.dart';
import 'package:megaladon/data/models/user_model.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/dictionary/dictionary_cubit.dart';
import 'package:megaladon/logic/screens/orders/badges/order_badges_cubit.dart';
import 'package:megaladon/logic/screens/safety/blocks_cubit.dart';
import 'package:megaladon/logic/screens/service/delete/service_delete_cubit.dart';
import 'package:megaladon/logic/screens/service/main/service_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/settings/push_notification_cubit.dart';
import 'package:megaladon/logic/screens/support/support_cubit.dart';
import 'package:megaladon/logic/screens/user/user_profile_cubit.dart';

import 'net.dart';

Map<String, dynamic> serviceJson(int id) =>
    {'id': id, 'title': 'Услуга $id', 'description': ''};

void main() {
  late FakeNet net;
  setUp(() => net = installNet());

  group('service main', () {
    const p2 = ServiceIndexRequestParams(rowsPerPage: 2);

    test('ошибка сервера: status error с текстом', () async {
      net.on('GET /services', (_) => err(500, 'Сбой'));
      final c = ServiceScreenMainCubit();
      await c.fetch(params: p2);
      expect(c.state.status, ServiceScreenMainStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('страница дописывается, пустая = конец, refresh сбрасывает', () async {
      net.on('GET /services', (o) {
        final s = o.queryParameters['startRow'] as int;
        return ok({'list': s >= 4 ? [] : many(serviceJson, s + 1, 2)});
      });
      final c = ServiceScreenMainCubit();
      await c.fetch(params: p2);
      await c.fetch(params: p2.copyWith(startRow: 2));
      expect(c.state.services.length, 4);
      await c.fetch(params: p2.copyWith(startRow: 4));
      expect(c.state.services.length, 4);
      expect(c.state.stock, true);
      await c.refresh();
      expect(c.state.services.map((s) => s.id), [1, 2]);
    });

    test('удаление услуги чужой: 403 → error', () async {
      net.on('DELETE /services/3/delete', (_) => err(403, 'Нельзя'));
      final c = ServiceDeleteCubit();
      await c.delete(3);
      expect((c.state as ServiceDeleteError).error.messages, ['Нельзя']);
    });
  });

  group('user profile', () {
    test('профиль грузится', () async {
      net.on('GET /user/5/public', (_) => ok({'user': userJson(5)}));
      final c = UserProfileCubit(5);
      await c.loadProfile();
      expect(c.state.profileStatus, LoadStatus.success);
      expect(c.state.user!.id, 5);
    });

    test('удалённый пользователь: 404 → error, не loading', () async {
      net.on('GET /user/5/public', (_) => err(404, 'Нет'));
      final c = UserProfileCubit(5);
      await c.loadProfile();
      expect(c.state.profileStatus, LoadStatus.error);
    });

    test('вкладка грузится один раз', () async {
      net.on('GET /adverts', (_) => ok({'list': many(advertJson, 1, 2)}));
      final c = UserProfileCubit(5);
      await c.loadTab(UserProfileTab.adverts);
      await c.loadTab(UserProfileTab.adverts);
      expect(net.count('GET /adverts'), 1);
      expect(c.state.adverts.length, 2);
      expect(net.calls.first.queryParameters['user_id'], 5);
    });

    test('ошибка вкладки и retry', () async {
      net.on('GET /order', (_) => err(500, 'Сбой'));
      final c = UserProfileCubit(5);
      await c.loadTab(UserProfileTab.orders);
      expect(c.state.statusOf(UserProfileTab.orders), LoadStatus.error);
      net.on('GET /order', (_) => ok({'list': many(orderJson, 1, 1)}));
      await c.retryTab(UserProfileTab.orders);
      expect(c.state.statusOf(UserProfileTab.orders), LoadStatus.success);
      expect(c.state.orders.length, 1);
    });
  });

  group('support / blocks / badges', () {
    test('обращения: список, пусто, ошибка', () async {
      net.on('GET /support/tickets', (_) => ok({
            'list': [
              {'id': 1, 'message': 'Помогите', 'status': 'unknown_status'}
            ]
          }));
      final c = SupportCubit();
      await c.fetch();
      expect(c.state.status, SupportStatus.success);
      expect(c.state.tickets.single.id, 1);
      net.on('GET /support/tickets', (_) => ok({'list': []}));
      await c.fetch();
      expect(c.state.tickets, isEmpty);
      net.on('GET /support/tickets', (_) => err(500, 'Сбой'));
      await c.fetch();
      expect(c.state.status, SupportStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('блокировка добавляет в список, повтор не дублирует', () async {
      net.on('POST /blocks', (_) => ok({'success': true}));
      final c = BlocksCubit(AuthBloc());
      final u = UserModel.fromJson(userJson(7));
      await c.block(u);
      await c.block(u);
      expect(c.state.users.length, 1);
      expect(c.state.isBlocked(7), true);
    });

    test('разблокировка убирает из списка', () async {
      net.on('POST /blocks', (_) => ok({'success': true}));
      net.on('DELETE /blocks/7', (_) => ok({'success': true}));
      final c = BlocksCubit(AuthBloc());
      await c.block(UserModel.fromJson(userJson(7)));
      await c.unblock(7);
      expect(c.state.isBlocked(7), false);
    });

    test('гость: список блокировок не запрашивается', () async {
      final c = BlocksCubit(AuthBloc());
      await c.fetch();
      expect(net.calls, isEmpty);
      expect(c.state.users, isEmpty);
    });

    test('гость: бейджи не запрашиваются и равны нулю', () async {
      final c = OrderBadgesCubit(AuthBloc());
      await c.fetch();
      expect(net.calls, isEmpty);
      expect(c.state.badges.total, 0);
      await c.close();
    });
  });

  group('push notification', () {
    test('init: подтягивает флаг сервера', () async {
      net.on('GET /user/push-status',
          (_) => ok({'success': true, 'push_notifications': true}));
      final c = PushNotificationCubit();
      await c.init();
      expect(c.state.status, PushNotificationStatus.loaded);
      expect(c.state.confirmed, true);
      expect(c.state.optimistic, true);
    });

    test('init: ошибка → status error с текстом', () async {
      net.on('GET /user/push-status', (_) => err(500, 'Сбой'));
      final c = PushNotificationCubit();
      await c.init();
      expect(c.state.status, PushNotificationStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('тап до загрузки игнорируется', () async {
      final c = PushNotificationCubit();
      c.toggle(true);
      expect(c.state.optimistic, isNull);
      await c.close();
    });

    test('быстрые тапы схлопываются в один POST', () async {
      net.on('GET /user/push-status', (_) => ok({'push_notifications': false}));
      net.on('POST /user/change-push-status', (_) => ok({'success': true}));
      final c = PushNotificationCubit();
      await c.init();
      c.toggle(true);
      c.toggle(false);
      c.toggle(true);
      expect(c.state.optimistic, true);
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(net.count('POST /user/change-push-status'), 1);
      expect(c.state.confirmed, true);
      expect(c.state.syncing, false);
      await c.close();
    });

    test('ошибка POST откатывает переключатель', () async {
      net.on('GET /user/push-status', (_) => ok({'push_notifications': false}));
      net.on('POST /user/change-push-status', (_) => err(500, 'Сбой'));
      final c = PushNotificationCubit();
      await c.init();
      c.toggle(true);
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(c.state.optimistic, false);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
      await c.close();
    });
  });

  group('dictionary', () {
    test('города загружаются', () async {
      net.on('GET /cities', (_) => ok({
            'list': [
              {'id': 1, 'title': 'Алматы'}
            ]
          }));
      final c = DictionaryCubit();
      await c.fetchCities();
      expect(c.state.cities.single.name, 'Алматы');
    });

    test('ошибка справочника → пустой список, без падения', () async {
      net.on('GET /order-categories', (_) => err(500, 'Сбой'));
      final c = DictionaryCubit();
      await c.fetchOrderCategories();
      expect(c.state.orderCategories, isEmpty);
    });

    test('initial: сбой одного справочника не мешает остальным', () async {
      net.on('GET /cities', (_) => err(500, 'Сбой'));
      net.on('GET /advert-categories', (_) => ok({
            'list': [
              {'id': 1, 'name': 'Авто'}
            ]
          }));
      net.on('GET /order-categories', (_) => ok({'list': []}));
      net.on('GET /company-types', (_) => ok({'list': []}));
      net.on('GET /subscriptions', (_) => ok({'list': []}));
      final c = DictionaryCubit();
      await c.initial();
      expect(c.state.cities, isEmpty);
      expect(c.state.advertCategories.single.name, 'Авто');
    });

    test('подписки: не-массив в list → пустой список', () async {
      net.on('GET /subscriptions', (_) => ok({'list': 'oops'}));
      final c = DictionaryCubit();
      await c.fetchSubscribesStore();
      expect(c.state.subscribesStore, isEmpty);
    });

    test('подписки магазина запрашиваются с type=store', () async {
      net.on('GET /subscriptions', (_) => ok({'list': []}));
      final c = DictionaryCubit();
      await c.fetchSubscribesExecutor();
      expect(net.calls.single.queryParameters['type'], 'executor');
    });
  });
}
