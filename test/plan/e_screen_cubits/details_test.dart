import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/logic/form/update/ad/ad_update_form_cubit.dart';
import 'package:megaladon/logic/screens/advert/delete/advert_delete_cubit.dart';
import 'package:megaladon/logic/screens/advert/details/advert_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/executor/my_reviews/executor_reviews_cubit.dart';
import 'package:megaladon/logic/screens/executors/details/executor_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/offers/details/offer_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/offers/list/offer_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/orders/delete/order_delete_cubit.dart';
import 'package:megaladon/logic/screens/orders/details/order_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/orders/review/review_cubit.dart';
import 'package:megaladon/logic/screens/store/details/store_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/store/rate/rate_store_cubit.dart';
import 'package:megaladon/logic/screens/store/reviews/store_reviews_cubit.dart';
import 'package:megaladon/logic/screens/user/reviews/user_reviews_cubit.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/data/repositories/review_repository.dart';

import 'net.dart';

Map<String, dynamic> offerJson(int id) => {
      'id': id,
      'executor_id': 2,
      'price': 100,
      'price_type': 'fixed',
      'date': '2026-01-01',
      'comment': 'ок',
    };

void main() {
  late FakeNet net;
  setUp(() => net = installNet());

  group('advert details/delete', () {
    AdvertScreenDetailsCubit build() =>
        AdvertScreenDetailsCubit(AdUpdateFormCubit(AuthBloc()));

    test('деталка грузится по id', () async {
      net.on('GET /adverts/3', (_) => ok({'advert': advertJson(3)}));
      final c = build();
      await c.fetch(id: 3);
      expect((c.state as AdvertScreenDetailsSuccess).advert.id, 3);
    });

    test('404: состояние error с сообщением, не loader', () async {
      net.on('GET /adverts/3', (_) => err(404, 'Не найдено'));
      final c = build();
      await c.fetch(id: 3);
      expect(c.state, isA<AdvertScreenDetailsError>());
      expect((c.state as AdvertScreenDetailsError).error.messages,
          ['Не найдено']);
    });

    test('тот же id не перезапрашивается, force — перезапрашивается', () async {
      net.on('GET /adverts/3', (_) => ok({'advert': advertJson(3)}));
      final c = build();
      await c.fetch(id: 3);
      await c.fetch(id: 3);
      expect(net.count('GET /adverts/3'), 1);
      await c.fetch(id: 3, force: true);
      expect(net.count('GET /adverts/3'), 2);
    });

    test('удаление: success', () async {
      net.on('DELETE /adverts/3/delete', (_) => ok({'success': true}));
      final c = AdvertDeleteCubit();
      await c.delete(3);
      expect(c.state, isA<AdvertDeleteSuccess>());
    });

    test('удаление чужого: 403 → error с текстом', () async {
      net.on('DELETE /adverts/3/delete', (_) => err(403, 'Нельзя'));
      final c = AdvertDeleteCubit();
      await c.delete(3);
      expect((c.state as AdvertDeleteError).error.messages, ['Нельзя']);
    });
  });

  group('order details/delete/review', () {
    test('заказ грузится вместе с my_offer_id', () async {
      net.on('GET /order/1',
          (_) => ok({'order': orderJson(1), 'my_offer_id': 9}));
      final c = OrderScreenDetailsCubit();
      await c.fetch(id: 1);
      expect(c.state.status, OrderScreenDetailsStateStatus.success);
      expect(c.state.order!.id, 1);
      expect(c.state.myOfferId, 9);
    });

    test('ошибка загрузки: status error и сообщение', () async {
      net.on('GET /order/1', (_) => err(500, 'Сбой'));
      final c = OrderScreenDetailsCubit();
      await c.fetch(id: 1);
      expect(c.state.status, OrderScreenDetailsStateStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('другой заказ не наследует myOfferId прошлого', () async {
      net.on('GET /order/1',
          (_) => ok({'order': orderJson(1), 'my_offer_id': 9}));
      net.on('GET /order/2', (_) => ok({'order': orderJson(2)}));
      final c = OrderScreenDetailsCubit();
      await c.fetch(id: 1);
      await c.fetch(id: 2);
      expect(c.state.order!.id, 2);
      expect(c.state.myOfferId, isNull);
    });

    test('завершение заказа → completed', () async {
      net.on('GET /order/1', (_) => ok({'order': orderJson(1)}));
      net.on('POST /order/1/complete', (_) => ok({'success': true}));
      final c = OrderScreenDetailsCubit();
      await c.fetch(id: 1);
      await c.complete();
      expect(c.state.status, OrderScreenDetailsStateStatus.completed);
    });

    test('завершение с ошибкой → errorMessage с текстом', () async {
      net.on('GET /order/1', (_) => ok({'order': orderJson(1)}));
      net.on('POST /order/1/complete', (_) => err(406, 'Нельзя завершить'));
      final c = OrderScreenDetailsCubit();
      await c.fetch(id: 1);
      await c.complete();
      expect(c.state.status, OrderScreenDetailsStateStatus.errorMessage);
      expect(c.state.errorMessage!.messages, ['Нельзя завершить']);
    });

    test('удаление заказа: success и error', () async {
      net.on('DELETE /order/1/delete', (_) => ok({'success': true}));
      final c = OrderDeleteCubit();
      await c.delete(1);
      expect(c.state, isA<OrderDeleteSuccess>());
      net.on('DELETE /order/2/delete', (_) => err(403, 'Чужой заказ'));
      final c2 = OrderDeleteCubit();
      await c2.delete(2);
      expect((c2.state as OrderDeleteError).error.messages, ['Чужой заказ']);
    });

    test('отзыв: успех, затем 422 с текстом', () async {
      net.on('POST /order/1/rate', (_) => ok({'success': true}));
      final c = ReviewCubit(ReviewRepository());
      await c.submit(1, 5, ' ок ', []);
      expect(c.state, isA<ReviewSuccess>());
      net.on('POST /order/2/rate', (_) => err(422, 'Оценка обязательна'));
      final c2 = ReviewCubit(ReviewRepository());
      await c2.submit(2, 0, '', []);
      expect((c2.state as ReviewError).error.messages, ['Оценка обязательна']);
    });
  });

  group('store/executor/offers/reviews', () {
    test('магазин: успех, кэш по id, ошибка', () async {
      net.on('GET /store/4', (_) => ok({'store': storeJson(4)}));
      final c = StoreScreenDetailsCubit();
      await c.fetch(id: 4);
      await c.fetch(id: 4);
      expect(net.count('GET /store/4'), 1);
      expect((c.state as StoreScreenDetailsSuccess).store.id, 4);
      net.on('GET /store/5', (_) => err(404, 'Нет магазина'));
      await c.fetch(id: 5);
      expect(c.state, isA<StoreScreenDetailsError>());
    });

    test('оценка магазина: успех и ошибка', () async {
      net.on('POST /store/4/rate', (_) => ok({'success': true}));
      final c = RateStoreCubit();
      await c.rate(storeId: 4, value: 5, comment: '', images: []);
      expect(c.state, isA<RateStoreSuccess>());
      net.on('POST /store/5/rate', (_) => err(422, 'Уже оценён'));
      final c2 = RateStoreCubit();
      await c2.rate(storeId: 5, value: 5, comment: '', images: []);
      expect((c2.state as RateStoreError).error.messages, ['Уже оценён']);
    });

    test('отзывы магазина: список, пусто, ошибка', () async {
      net.on('GET /store/4/ratings', (_) => ok({'list': many(reviewJson, 1, 2)}));
      final c = StoreReviewsCubit(4);
      await c.fetch();
      expect(c.state.status, StoreReviewsStatus.success);
      expect(c.state.reviews.length, 2);
      net.on('GET /store/4/ratings', (_) => ok({'list': []}));
      await c.fetch();
      expect(c.state.reviews, isEmpty);
      net.on('GET /store/4/ratings', (_) => err(500, 'Сбой'));
      await c.fetch();
      expect(c.state.status, StoreReviewsStatus.error);
      expect(c.state.error?.messages, ['Server error. Please try again later']);
    });

    test('исполнитель: успех и ошибка', () async {
      net.on('GET /executor/7',
          (_) => ok({'executor': {'id': 7, 'name': 'Иван'}}));
      final c = ExecutorScreenDetailsCubit();
      await c.fetch(executorId: 7);
      expect((c.state as ExecutorScreenDetailsSuccess).executor.id, 7);
      net.on('GET /executor/8', (_) => err(404, 'Нет исполнителя'));
      await c.fetch(executorId: 8);
      expect(c.state, isA<ExecutorScreenDetailsError>());
    });

    test('мои отзывы: список и ошибка', () async {
      net.on('GET /executor/my/ratings',
          (_) => ok({'list': many(reviewJson, 1, 3)}));
      final c = ExecutorReviewsCubit();
      await c.fetch();
      expect(c.state.reviews.length, 3);
      net.on('GET /executor/my/ratings', (_) => err(401, 'Нужен вход'));
      await c.fetch();
      expect(c.state.status, ExecutorReviewsStatus.error);
      expect(c.state.error!.messages, ['Нужен вход']);
    });

    test('отзывы пользователя: список, пусто, ошибка', () async {
      net.on('GET /user/5/ratings', (_) => ok({'list': many(reviewJson, 1, 1)}));
      final c = UserReviewsCubit(5);
      await c.fetch();
      expect(c.state.reviews.length, 1);
      net.on('GET /user/5/ratings', (_) => ok({'list': []}));
      await c.fetch();
      expect(c.state.reviews, isEmpty);
      net.on('GET /user/5/ratings', (_) => err(500, 'Сбой'));
      await c.fetch();
      expect(c.state.status, UserReviewsStatus.error);
    });

    test('отклики заказа: список и ошибка', () async {
      net.on('GET /order/1/offer', (_) => ok({'list': many(offerJson, 1, 2)}));
      final c = OfferScreenMainCubit();
      await c.fetch(orderId: 1);
      expect((c.state as OfferScreenMainSuccess).offers.length, 2);
      net.on('GET /order/1/offer', (_) => err(500, 'Сбой'));
      await c.fetch(orderId: 1);
      expect(c.state, isA<OfferScreenMainError>());
    });

    test('деталка отклика: успех, кэш, ошибка', () async {
      net.on('GET /order/1/offer/3', (_) => ok({'offer': offerJson(3)}));
      final c = OfferScreenDetailsCubit();
      await c.fetch(orderId: 1, offerId: 3);
      await c.fetch(orderId: 1, offerId: 3);
      expect(net.count('GET /order/1/offer/3'), 1);
      expect((c.state as OfferScreenDetailsSuccess).offer.id, 3);
      net.on('GET /order/1/offer/4', (_) => err(404, 'Нет отклика'));
      await c.fetch(orderId: 1, offerId: 4);
      expect(c.state, isA<OfferScreenDetailsError>());
    });
  });
}
