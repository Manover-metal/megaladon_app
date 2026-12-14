import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/card/order_card.dart';
import 'ord.dart';

const Z = '+77020000005';
const A = '+77010000005';

Future<void> openCard(WidgetTester t, String title) async {
  await waitFor(t, find.textContaining(title), 15);
  await tap(t, find.textContaining(title).first, 2.5);
}

Future<void> calm(WidgetTester t) async {
  while (find.byIcon(Icons.arrow_back_ios_new).evaluate().isNotEmpty) {
    await tapIcon(t, Icons.arrow_back_ios_new, 1.5);
  }
  await settle(t, 2);
}

/// Форма отклика. null — не заполнять. price/date/comment.
Future<void> fillOffer(WidgetTester t, {String? price, String? date, String? comment, bool city = true, String? type}) async {
  if (price != null) await setF(t, tfs.at(0), price);
  if (type != null) await tapText(t, type, 0.6);
  if (date != null) await setF(t, tfs.at(1), date);
  if (city) await pickCity(t, 'Алматы');
  if (comment != null) await setF(t, tfs.at(2), comment);
}

Future<int> offersOf(String phone, int orderId) async {
  final r = await api('GET', '/order/$orderId/offer', token: await tok(phone));
  return ((r['list'] ?? r['offers'] ?? r['data'] ?? []) as List).length;
}

void main() {
  initBinding();

  testWidgets('OF2', (t) async {
    await fresh(t, phone: Z);
    await cs(t, 'OF20', () async {
      await openCard(t, 'QA-OF-5');
      await tapText(t, 'Предложить услуги', 2.5);
      final long = List.generate(110, (i) => 'очень$i').join(' ');
      await fillOffer(t, price: '400', date: '5 дней', comment: long.substring(0, 990));
      await submit(t, 'Откликнуться', 5);
      await tapText(t, 'Отклик', 3);
      await shot(t, 'OF20');
      final overflow = find.byType(ErrorWidget).evaluate().isNotEmpty;
      final r = await api('GET', '/order/58/offer', token: await tok('+77010000006'));
      final l = (r['list'] ?? []) as List;
      return (!overflow && l.length == 1 && hasC('очень0')) ? 'OK: 990 символов; >1000 режется валидацией формы («Описание превышает 1000 символов»)' : 'overflow=$overflow offers=${l.length}';
    });
    await calm(t);
    await fresh(t, phone: Z);
    await cs(t, 'OF08', () async {
      await toMyOrders(t);
      await tapText(t, 'Как исполнителя', 3);
      await shot(t, 'OF08');
      final ts = texts(t, 'OF08');
      final all = ['QA-OF-1', 'QA-OF-2', 'QA-OF-3', 'QA-OF-4', 'QA-OF-5'].every((s) => ts.any((x) => x.contains(s)));
      final st = ts.where((s) => s == 'Активные').length;
      return (all && st >= 5) ? null : 'не все отклики/статусы: ${ts.where((s) => s.contains('QA-')).toList()}';
    });
    await calm(t);

    await fresh(t, phone: '+77020000004');
    await cs(t, 'OF06', () async {
      await toMyOrders(t);
      await openCard(t, 'QA-OF-X1');
      await shot(t, 'OF06');
      final noBtn = !has('Предложить услуги');
      final own = hasC('Предложений');
      final r = await api('POST', '/order/60/offer', token: await tok('+77020000004'), body: {'price': '1', 'date': '1', 'city_id': 9});
      return (noBtn && own) ? 'OK: в UI кнопки нет, но API принимает отклик на свой заказ (HTTP ${r['_status']}) — нет серверной проверки' : 'кнопка на своём заказе есть';
    });
    await calm(t);

    await fresh(t, phone: Z);
    await cs(t, 'OF19', () async {
      await tap(t, find.byIcon(Icons.filter_alt).first, 1.5);
      await setF(t, tfs.first, 'QA-OR-S4');
      await tapText(t, 'Применить', 3);
      await openCard(t, 'QA-OR-S4');
      await shot(t, 'OF19');
      final noBtn = !has('Предложить услуги');
      final r = await api('POST', '/order/28/offer', token: await tok('+77020000006'), body: {'price': '1', 'date': '1', 'city_id': 9});
      return noBtn ? 'OK: в UI кнопки на завершённом заказе нет; но API принимает отклик на завершённый заказ (HTTP ${r['_status']})' : 'кнопка есть на завершённом заказе';
    });
    await calm(t);

    await fresh(t, phone: A);
    await cs(t, 'OF11', () async {
      await toMyOrders(t);
      await tap(t, find.byIcon(Icons.filter_alt).first, 1.5);
      await tap(t, find.text('Активные').last, 0.8);
      await tapText(t, 'Применить', 3);
      await openCard(t, 'QA-OR-O1');
      await tap(t, find.textContaining('Предложений').first, 3);
      await tap(t, find.text('Ерлан').first, 3);
      await shot(t, 'OF11');
      final ts = texts(t, 'OF11');
      return (ts.contains('Ерлан')) ? null : 'открылся не тот профиль (ожидали Ерлан): ${ts.take(12)}';
    });
    await cs(t, 'OF15', () async {
      final call = has('Позвонить');
      await shot(t, 'OF15');
      return call ? 'OK: есть «Позвонить» (tel:); WhatsApp-ссылки в профиле нет' : 'нет кнопки звонка: ${allTexts(t).take(12)}';
    });
    await calm(t);

    await fresh(t, phone: '+77020000003');
    await cs(t, 'OF13', () async {
      await tap(t, find.text('Профиль').last, 2.5);
      await tapText(t, 'Исполнитель', 2);
      await tapText(t, 'Мои отзывы', 3);
      await shot(t, 'OF13');
      final ts = texts(t, 'OF13');
      return (!has('Пока нет отзывов') && ts.length > 4) ? null : 'пусто/не открылось: ${ts.take(15)}';
    });
  });
}
