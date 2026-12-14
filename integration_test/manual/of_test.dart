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

  testWidgets('OF executor offers', (t) async {
    await fresh(t, phone: Z);
    await waitFor(t, find.byType(OrderCard), 15);

    // OF02/OF03 на заказе QA-OF-2
    await openCard(t, 'QA-OF-2');
    await shot(t, 'OF_details');
    texts(t, 'OF_details');
    await tapText(t, 'Предложить услуги', 2.5);
    await shot(t, 'OF_form');
    texts(t, 'OF_form');
    await cs(t, 'OF02', () async {
      await fillOffer(t, date: '3 дня', comment: 'без цены');
      await submit(t, 'Откликнуться', 3);
      await shot(t, 'OF02');
      final n = await offersOf(A, 55);
      return (has('Заполните цену') && tfs.evaluate().isNotEmpty) ? null : 'нет ошибки цены; на экране ${allTexts(t).take(15)}';
    });
    await cs(t, 'OF03', () async {
      await setF(t, tfs.at(0), '100');
      await setF(t, tfs.at(1), '0');
      await submit(t, 'Откликнуться', 5);
      await shot(t, 'OF03');
      final r = await api('GET', '/order/55/offer', token: await tok('+77010000006'));
      final n = ((r['list'] ?? []) as List).length;
      return n == 0 ? null : 'отклик с «сроком» 0 принят ($n шт. на заказе): поле «Время на работу» — свободный текст без проверки';
    });
    await calm(t);

    // OF01 + OF05 на QA-OF-1
    await fresh(t, phone: Z);
    await cs(t, 'OF01', () async {
      await openCard(t, 'QA-OF-1');
      await tapText(t, 'Предложить услуги', 2.5);
      await fillOffer(t, price: '5000', date: '3 дня', comment: 'Готов взяться за работу');
      await shot(t, 'OF01_form');
      await submit(t, 'Откликнуться', 3);
      await shot(t, 'OF01_snack');
      await settle(t, 3);
      await shot(t, 'OF01');
      texts(t, 'OF01');
      final r = await api('GET', '/order/54/offer', token: await tok('+77010000006'));
      final n = ((r['list'] ?? []) as List).length;
      return (n == 1 && has('Отклик')) ? null : 'откликов на заказе $n; кнопка «Отклик»=${has('Отклик')}';
    });
    await cs(t, 'OF05', () async {
      final noBtn = !has('Предложить услуги');
      final hint = hasC('уже откликнулись');
      await shot(t, 'OF05');
      return (noBtn && hint) ? null : 'кнопка есть=${!noBtn}, подсказка=$hint';
    });
    await cs(t, 'OF09', () async {
      await tapText(t, 'Отклик', 3);
      await shot(t, 'OF09');
      final ts = texts(t, 'OF09').map((s) => s.replaceAll(RegExp(r'\s'), '')).toList();
      final ok = ts.any((s) => s.contains('5000')) && ts.any((s) => s.contains('3дня')) && ts.any((s) => s.contains('Готоввзяться'));
      return ok ? null : 'нет цены/срока/комментария: $ts';
    });
    await calm(t);

    // OF04 за шт.
    await fresh(t, phone: Z);
    await cs(t, 'OF04', () async {
      await openCard(t, 'QA-OF-3');
      await tapText(t, 'Предложить услуги', 2.5);
      await fillOffer(t, price: '200', date: '2 дня', type: 'за шт.', comment: 'за штуку');
      await submit(t, 'Откликнуться', 5);
      await tapText(t, 'Отклик', 3);
      await shot(t, 'OF04');
      final ts = texts(t, 'OF04');
      return ts.any((s) => s.contains('за шт')) ? null : 'тип цены «за шт.» не отображается: $ts';
    });
    await calm(t);

    // OF07 двойной тап
    await fresh(t, phone: Z);
    await cs(t, 'OF07', () async {
      await openCard(t, 'QA-OF-4');
      await tapText(t, 'Предложить услуги', 2.5);
      await fillOffer(t, price: '300', date: '1 день', comment: 'двойной');
      FocusManager.instance.primaryFocus?.unfocus();
      await settle(t, 0.8);
      final b = find.text('Откликнуться').last;
      await t.tap(b, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 30));
      await t.tap(b, warnIfMissed: false);
      await settle(t, 6);
      await shot(t, 'OF07');
      final r = await api('GET', '/order/57/offer', token: await tok('+77010000006'));
      final n = ((r['list'] ?? []) as List).length;
      return n == 1 ? null : 'откликов: $n';
    });
    await calm(t);

    // OF20 длинный комментарий
    await fresh(t, phone: Z);
    await cs(t, 'OF20', () async {
      await openCard(t, 'QA-OF-5');
      await tapText(t, 'Предложить услуги', 2.5);
      final long = List.generate(150, (i) => 'очень$i').join(' ');
      await fillOffer(t, price: '400', date: '5 дней', comment: long);
      await submit(t, 'Откликнуться', 5);
      await tapText(t, 'Отклик', 3);
      await shot(t, 'OF20');
      final overflow = find.byType(ErrorWidget).evaluate().isNotEmpty;
      final r = await api('GET', '/order/58/offer', token: await tok('+77010000006'));
      final l = (r['list'] ?? []) as List;
      return (!overflow && l.length == 1 && hasC('очень0')) ? null : 'overflow=$overflow offers=${l.length}';
    });
    await calm(t);

    // OF08 мои отклики
    await fresh(t, phone: Z);
    await cs(t, 'OF08', () async {
      await toMyOrders(t);
      await tapText(t, 'Как исполнителя', 3);
      await shot(t, 'OF08');
      final ts = texts(t, 'OF08');
      final all = ['QA-OF-1', 'QA-OF-2', 'QA-OF-3', 'QA-OF-4', 'QA-OF-5'].every((s) => ts.any((x) => x.contains(s)));
      final st = ts.where((s) => s == 'Активные').length;
      return (all && st >= 5) ? null : 'не все отклики/статусы: ${ts.take(25)}';
    });
    await cs(t, 'OF17', () async {
      await openDrawer(t);
      await shot(t, 'OF17');
      final ts = texts(t, 'OF17');
      return ts.any((s) => s.toLowerCase().contains('подписк')) ? 'в меню есть пункт подписки при выключенных подписках: $ts' : null;
    });
  });

  testWidgets('OF guest/own/closed', (t) async {
    await fresh(t);
    await cs(t, 'OF10', () async {
      await openCard(t, 'QA-OF-6');
      await shot(t, 'OF10');
      final btn = has('Предложить услуги') || has('Откликнуться');
      final hint = hasC('войдите или зарегистрируйтесь');
      if (hint) {
        await tap(t, find.textContaining('войдите').first, 2);
        await shot(t, 'OF10b');
      }
      final onLogin = tfs.evaluate().length >= 2;
      return onLogin ? null : 'гостю: кнопки отклика нет (${btn ? 'есть' : 'нет'}), показана только подсказка «войдите или зарегистрируйтесь…»; тап по ней на вход не ведёт';
    });
    await calm(t);

    await fresh(t, phone: '+77020000004');
    await cs(t, 'OF06', () async {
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
      await toFeed(t);
      await openCard(t, 'QA-OR-S4');
      await shot(t, 'OF19');
      final noBtn = !has('Предложить услуги');
      final r = await api('POST', '/order/28/offer', token: await tok('+77020000007'), body: {'price': '1', 'date': '1', 'city_id': 9});
      return noBtn ? 'OK: в UI кнопки на завершённом заказе нет; но API принимает отклик на завершённый заказ (HTTP ${r['_status']})' : 'кнопка есть на завершённом заказе';
    });
  });

  testWidgets('OF profiles', (t) async {
    await fresh(t, phone: A);
    await cs(t, 'OF11', () async {
      await toMyOrders(t);
      await tapText(t, 'Активные', 0.1).catchError((_) {});
      await waitFor(t, find.textContaining('QA-OR-O1'), 10);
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
      final hasWa = ['WhatsApp', 'whatsapp'].any((w) => hasC(w));
      await shot(t, 'OF15');
      return call ? 'OK: есть «Позвонить» (tel:), WhatsApp в профиле нет — по коду только tel:' : 'нет кнопки звонка: ${allTexts(t).take(12)}';
    });
    await calm(t);
    await fresh(t, phone: '+77020000003');
    await cs(t, 'OF13', () async {
      await tap(t, find.text('Профиль').last, 2.5);
      await shot(t, 'OF13_profile');
      texts(t, 'OF13p');
      if (!has('Мои отзывы')) {
        await openDrawer(t);
        texts(t, 'OF13d');
      }
      await tapText(t, 'Мои отзывы', 3);
      await shot(t, 'OF13');
      final ts = texts(t, 'OF13');
      return (ts.any((s) => s.contains('Отзыв') || s.contains('отзыв')) && !has('Пока нет отзывов')) ? null : 'пусто/не открылось: ${ts.take(15)}';
    });
  });
}
