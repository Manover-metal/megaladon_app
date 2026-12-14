import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/card/order_card.dart';
import 'package:megaladon/presentation/widgets/badge/unread_badge.dart';
import 'ord.dart';

const A = '+77010000005';

Future<void> openCard(WidgetTester t, String title) async {
  await waitFor(t, find.textContaining(title), 10);
  await tap(t, find.textContaining(title).first, 2.5);
}

Future<void> chipFilter(WidgetTester t, String chip) async {
  await tap(t, find.byIcon(Icons.filter_alt).first, 1.5);
  await tap(t, find.text(chip).last, 0.8);
  await tapText(t, 'Применить', 3);
}

Future<void> calm(WidgetTester t) async {
  if (find.byIcon(Icons.arrow_back_ios_new).evaluate().isNotEmpty) {
    await tapIcon(t, Icons.arrow_back_ios_new, 3);
  }
  await settle(t, 3);
}

Future<Map<String, dynamic>?> orderBy(String token, String title) async {
  final r = await api('GET', '/order/my?rowsPerPage=200&desc=1', token: token);
  for (final o in (r['list'] ?? r['orders'] ?? []) as List) {
    if ((o['title'] as String).contains(title)) return o as Map<String, dynamic>;
  }
  return null;
}

void main() {
  initBinding();

  testWidgets('OR edit/delete', (t) async {
    final token = await tok(A);
    await fresh(t, phone: A);
    await toMyOrders(t);

    await cs(t, 'OR13', () async {
      await openCard(t, 'QA-OR-E1');
      await tapIcon(t, Icons.more_horiz);
      await shot(t, 'OR13_menu');
      await tapText(t, 'Изменить', 2.5);
      await setF(t, tfs.at(2), '9999');
      await shot(t, 'OR13_form');
      await submit(t, 'Изменить', 6);
      await shot(t, 'OR13');
      final ts = texts(t, 'OR13').map((s) => s.replaceAll(RegExp(r'\s'), '')).toList();
      final o = await orderBy(token, 'QA-OR-E1');
      return (ts.any((s) => s.contains('9999')) && '${o?['price_max']}'.startsWith('9999')) ? null : 'в деталях нет 9 999; api=${o?['price_max']}';
    });

    await calm(t);
    await fresh(t, phone: A);
    await toMyOrders(t);
    await cs(t, 'OR14', () async {
      await openCard(t, 'QA-OR-E2');
      await tapIcon(t, Icons.more_horiz);
      await tapText(t, 'Изменить', 2.5);
      await setF(t, tfs.at(2), '');
      await submit(t, 'Изменить', 6);
      await shot(t, 'OR14');
      final ts = texts(t, 'OR14');
      final o = await orderBy(token, 'QA-OR-E2');
      final pm = o?['price_max'];
      final cleared = pm == null || '$pm' == '0' || '$pm' == '0.00';
      if (!cleared) return 'цена не убралась: api=$pm; на экране: ${ts.where((s) => s.contains('₸'))}';
      return ts.any((s) => s.toLowerCase().contains('договор')) ? null : 'цена убрана (api=$pm), но надписи «договорная» нет — бюджет просто не показывается';
    });
    verdict('OR15', true, 'SKIP: фото через системный пикер');

    // OR16 / OR17
    await calm(t);
    await fresh(t, phone: A);
    await toMyOrders(t);
    await cs(t, 'OR16', () async {
      await openCard(t, 'QA-OR-D1');
      await tapIcon(t, Icons.more_horiz);
      await tapText(t, 'Удалить', 0.6);
      await shot(t, 'OR16_after_tap');
      final dialog = find.byType(AlertDialog).evaluate().isNotEmpty || find.textContaining('Вы уверены').evaluate().isNotEmpty;
      await settle(t, 3);
      await shot(t, 'OR16');
      final o = await orderBy(token, 'QA-OR-D1');
      final inList = hasC('QA-OR-D1');
      return dialog ? (inList ? 'диалог есть, но заказ остался в списке' : null)
          : 'нет подтверждения: заказ удалён по одному тапу (api status=${o?['status_code']}); в «Моих заказах» ${inList ? 'остался (архив)' : 'пропал'}';
    });
    await cs(t, 'OR17', () async {
      final o = await orderBy(token, 'QA-OR-D2');
      return 'отменить удаление негде — диалога подтверждения нет (см. OR16); D2 цел: status=${o?['status_code']}';
    });
  });

  testWidgets('OR status filter + empty', (t) async {
    await settle(t, 3);
    await fresh(t, phone: A);
    await toMyOrders(t);
    final cases = {
      'На проверке': ['QA-OR-S1', 'QA-OR-F1'],
      'Активные': ['QA-OR-O1', 'QA-OR-S1'],
      'В работе': ['QA-OR-S3', 'QA-OR-S4'],
      'Выполнен': ['QA-OR-S4', 'QA-OR-S3'],
      'Архив ': ['QA-OR-S5', 'QA-OR-S4'],
    };
    var fails = <String>[];
    for (final e in cases.entries) {
      await chipFilter(t, e.key);
      await shot(t, 'OR18_${e.key.trim().replaceAll(' ', '_').hashCode}');
      final cards = find.byType(OrderCard).evaluate().length;
      final stOk = find.byType(OrderCard).evaluate().every((el) => find.descendant(of: find.byWidget(el.widget), matching: find.text(e.key.trim())).evaluate().isNotEmpty);
      final r = hasC(e.value[0]) && !hasC(e.value[1]) && stOk;
      print('OR18 ${e.key}: cards=$cards has=${hasC(e.value[0])} lacks=${!hasC(e.value[1])} stOk=$stOk');
      if (!r) fails.add(e.key);
    }
    verdict('OR18', fails.isEmpty, 'фильтр статусов (чипы в шторке фильтра; вкладок по статусам нет): ошибки в ${fails}');

    // OR19 пусто
    final p = '+770920${(DateTime.now().millisecondsSinceEpoch ~/ 1000 % 90000 + 10000)}';
    await apiUser(p, 'Пустой Тест');
    await fresh(t, phone: p);
    await cs(t, 'OR19', () async {
      await toMyOrders(t);
      await shot(t, 'OR19');
      final ts = texts(t, 'OR19');
      final hint = ts.any((s) => s.toLowerCase().contains('нет') || s.toLowerCase().contains('пока') || s.toLowerCase().contains('пуст') || s.toLowerCase().contains('создайте'));
      return hint ? null : 'пустое состояние без подсказки: $ts';
    });
  });

  testWidgets('OR badges + offers + foreign', (t) async {
    final token = await tok(A);
    await fresh(t, phone: A);
    await toMyOrders(t);
    await chipFilter(t, 'Активные');
    Finder badgeIn(String title) => find.descendant(
        of: find.ancestor(of: find.textContaining(title), matching: find.byType(OrderCard)).first,
        matching: find.byType(UnreadBadge));
    int before = 0;
    final tabBefore = <String>[];
    await cs(t, 'OR27', () async {
      await waitFor(t, find.textContaining('QA-OR-O1'), 10);
      await t.ensureVisible(find.textContaining('QA-OR-O1').first);
      await shot(t, 'OR27a');
      before = badgeIn('QA-OR-O1').evaluate().length;
      tabBefore.addAll(allTexts(t).where((s) => RegExp(r'^\d+$').hasMatch(s)));
      await openCard(t, 'QA-OR-O1');
      await shot(t, 'OR25_details');
      // OR25: список откликов
      final btn = find.textContaining('Предложений');
      final okBtn = btn.evaluate().isNotEmpty;
      if (okBtn) {
        await tap(t, btn.first, 3);
        await shot(t, 'OR25');
        final ts = texts(t, 'OR25').map((s) => s.replaceAll(RegExp(r'\s'), '')).toList();
        verdict('OR25', ts.any((s) => s.contains('15000')) && ts.any((s) => s.contains('18000')) && ts.any((s) => s.contains('5дней') || s.contains('5 дней')), 'список откликов: ${ts.take(30)}');
        await tapIcon(t, Icons.arrow_back_ios_new);
      } else {
        verdict('OR25', false, 'нет кнопки «Предложений»');
      }
      await tapIcon(t, Icons.arrow_back_ios_new);
      await settle(t, 3);
      await shot(t, 'OR27b');
      final after = badgeIn('QA-OR-O1').evaluate().length;
      return (before > 0 && after == 0) ? null : 'бейдж на карточке O1: до=$before после=$after';
    });

    // OR26
    await fresh(t, phone: A);
    await toFeed(t);
    await cs(t, 'OR26', () async {
      await openCard(t, 'QA-OR-B1');
      await shot(t, 'OR26');
      final noEditInline = !has('Изменить') && !has('Удалить');
      await tapIcon(t, Icons.more_horiz);
      await shot(t, 'OR26_menu');
      final noEdit = !has('Изменить') && !has('Удалить');
      final u = await api('POST', '/order/31/update', token: token, body: {'title': 'hack', 'execution_days': 1, 'city_id': 9});
      final d = await api('DELETE', '/order/31/delete', token: token);
      return (noEditInline && noEdit && u['_status'] != 200 && d['_status'] != 200) ? null : 'edit=${!noEdit} apiUpdate=${u['_status']} apiDelete=${d['_status']}';
    });
  });
}
