import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/card/order_card.dart';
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

void main() {
  initBinding();
  final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000;

  testWidgets('OR create success', (t) async {
    await fresh(t, phone: A);
    // OR01 все поля (без фото) + OR12 бейдж
    final t1 = 'QA-OR01 $ts';
    await cs(t, 'OR01', () async {
      await openCreate(t);
      await fillOrder(t, title: t1, desc: 'Полное описание заказа', price: '12345', days: '7');
      await submit(t, 'Создать', 5);
      await shot(t, 'OR01_list');
      if (!hasC(t1)) return 'нет в «Моих заказах»';
      await openCard(t, t1);
      await shot(t, 'OR01');
      final ts2 = texts(t, 'OR01');
      final ok = ts2.any((s) => s.replaceAll(RegExp(r'\s'), '').contains('12345')) && ts2.any((s) => s.contains('7 дн')) && ts2.contains('Полное описание заказа') && ts2.any((s) => s.contains('Астана'));
      return ok ? 'OK: фото не проверялось (системный пикер)' : 'поля в деталях не сошлись: $ts2';
    });
    await cs(t, 'OR12', () async {
      final ok = has('На проверке');
      return ok ? null : 'нет бейджа «На проверке» в деталях';
    });
    await tapIcon(t, Icons.arrow_back_ios_new);
    await cs(t, 'OR12b', () async {
      final card = find.ancestor(of: find.textContaining(t1), matching: find.byType(OrderCard));
      final st = find.descendant(of: card.first, matching: find.text('На проверке'));
      return st.evaluate().isNotEmpty ? null : 'на карточке нет бейджа';
    });

    // OR02 без цены
    final t2 = 'QA-OR02 $ts';
    await cs(t, 'OR02', () async {
      await openCreate(t);
      await fillOrder(t, title: t2, desc: 'без цены', days: '3');
      await submit(t, 'Создать', 5);
      await openCard(t, t2);
      await shot(t, 'OR02');
      final ts2 = texts(t, 'OR02');
      if (ts2.any((s) => s.toLowerCase().contains('договор'))) return null;
      return 'нет надписи «договорная»: без цены карточка/детали просто не показывают бюджет (${ts2.where((s) => s.contains('₸')).length} цен на экране)';
    });
    await tapIcon(t, Icons.arrow_back_ios_new);

    // OR08 длинное описание (900 символов)
    final t3 = 'QA-OR08 $ts';
    final long = List.generate(90, (i) => 'слово$i').join(' ');
    await cs(t, 'OR08', () async {
      await openCreate(t);
      await fillOrder(t, title: t3, desc: long, days: '3');
      await submit(t, 'Создать', 5);
      await shot(t, 'OR08_list');
      final card = find.ancestor(of: find.textContaining(t3), matching: find.byType(OrderCard));
      final d = find.descendant(of: card.first, matching: find.textContaining('слово0'));
      final w = d.evaluate().isEmpty ? null : d.evaluate().first.widget as Text;
      await openCard(t, t3);
      await shot(t, 'OR08');
      final full = hasC('слово89');
      return (w != null && w.maxLines == 2 && full && find.byType(ErrorWidget).evaluate().isEmpty) ? null : 'maxLines=${w?.maxLines} полныйТекст=$full';
    });
    await tapIcon(t, Icons.arrow_back_ios_new);

    // OR09 двойной тап
    final t4 = 'QA-OR09 $ts';
    await cs(t, 'OR09', () async {
      await openCreate(t);
      await fillOrder(t, title: t4, desc: 'двойной', days: '3');
      FocusManager.instance.primaryFocus?.unfocus();
      await settle(t, 0.8);
      final b = find.text('Создать').last;
      await t.ensureVisible(b);
      await t.tap(b, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 30));
      await t.tap(b, warnIfMissed: false);
      await settle(t, 6);
      await shot(t, 'OR09');
      final r = await api('GET', '/order/my?rowsPerPage=100&desc=1', token: await tok(A));
      final n = ((r['orders'] ?? r['data'] ?? []) as List).where((o) => (o['title'] as String).contains(t4)).length;
      return n == 1 ? null : 'создано заказов: $n (raw keys ${r.keys})';
    });

    // OR10: без фото-пикера
    verdict('OR10', true, 'SKIP: фото через системный пикер');
  });
}
