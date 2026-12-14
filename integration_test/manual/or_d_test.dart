import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/card/order_card.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'ord.dart';

Future<void> filter(WidgetTester t, Future<void> Function() body) async {
  await tap(t, find.byIcon(Icons.filter_alt).first, 1.5);
  await body();
  await tapText(t, 'Применить', 3);
}

Future<void> sortBy(WidgetTester t, String field, String dir) async {
  await tap(t, find.byIcon(Icons.sort).first, 1.5);
  await tap(t, find.text(field).last, 0.6);
  await tap(t, find.text(dir).last, 0.6);
  await tapText(t, 'Применить', 3);
}

List<int> prices(WidgetTester t) {
  final out = <int>[];
  for (final s in allTexts(t)) {
    if (s.contains('₸')) {
      final d = s.replaceAll(RegExp(r'[^0-9]'), '');
      if (d.isNotEmpty) out.add(int.parse(d));
    }
  }
  return out;
}

List<String> cardTitles(WidgetTester t) {
  final out = <String>[];
  for (final el in find.byType(OrderCard).evaluate()) {
    final tf = find.descendant(of: find.byWidget(el.widget), matching: find.byType(Text));
    final ws = tf.evaluate().map((e) => (e.widget as Text).data ?? '').toList();
    // заголовок — второй текст после статуса и даты (статус, [дата], заголовок)
    out.add(ws.length > 2 ? ws[2] : ws.join('|'));
  }
  return out;
}

void main() {
  initBinding();

  testWidgets('OR feed', (t) async {
    await fresh(t);
    await waitFor(t, find.byType(OrderCard), 15);
    await shot(t, 'OR20_start');
    final startCount = find.byType(OrderCard).evaluate().length;

    await cs(t, 'OR20', () async {
      await filter(t, () async {
        await pickCat(t, find.byType(CategoryPicker).first, 'Резка металла', 'Лазерная резка');
      });
      await shot(t, 'OR20');
      final p = hasC('QA-OR-P'), f = hasC('QA-OR-F1') || hasC('QA-OR-B1') || hasC('QA-OR-O1');
      return (p && !f) ? null : 'есть P=$p, чужие категории=$f, карточек ${find.byType(OrderCard).evaluate().length}';
    });

    await cs(t, 'OR23', () async {
      await filter(t, () async {
        await tapText(t, 'Сбросить', 1);
      });
      await shot(t, 'OR23');
      final n = find.byType(OrderCard).evaluate().length;
      return (hasC('QA-OR-B1') && hasC('QA-OR-P') && n >= startCount - 1) ? null : 'после сброса карточек $n (было $startCount), B1=${hasC('QA-OR-B1')}';
    });

    await cs(t, 'OR21', () async {
      await filter(t, () async {
        await pickCity(t, 'Астана');
      });
      await shot(t, 'OR21');
      final n = find.byType(OrderCard).evaluate().length;
      final astana = find.text('Астана').evaluate().length;
      final other = find.text('Алматы').evaluate().length + find.text('Павлодар').evaluate().length + find.text('Шымкент').evaluate().length;
      return (n > 0 && astana >= n && other == 0) ? null : 'карточек $n, Астана $astana, других городов $other';
    });
    await filter(t, () async { await tapText(t, 'Сбросить', 1); });

    await cs(t, 'OR22a', () async {
      await sortBy(t, 'По бюджету', 'По возрастанию');
      await shot(t, 'OR22a');
      final p = prices(t);
      final sorted = [...p]..sort();
      return (p.length > 2 && p.join() == sorted.join()) ? null : 'цены по возрастанию: $p';
    });
    await cs(t, 'OR22b', () async {
      await sortBy(t, 'По бюджету', 'По убыванию');
      await shot(t, 'OR22b');
      final p = prices(t);
      final sorted = [...p]..sort((a, b) => b.compareTo(a));
      return (p.length > 2 && p.join() == sorted.join()) ? null : 'цены по убыванию: $p';
    });
    await cs(t, 'OR22c', () async {
      await sortBy(t, 'По созданию', 'По возрастанию');
      await shot(t, 'OR22c');
      final tt = cardTitles(t);
      print('OLD-FIRST: $tt');
      final first = tt.isNotEmpty ? tt.first : '';
      // старые сначала: самый старый демо-заказ id=1 (65-тонн ...) а не наши QA
      return (!first.contains('QA-OR')) ? null : 'первым идёт новый: $first';
    });
    await sortBy(t, 'По созданию', 'По убыванию');

    // OR24 пагинация
    await cs(t, 'OR24', () async {
      await filter(t, () async { await tapText(t, 'Сбросить', 1); });
      await waitFor(t, find.byType(OrderCard), 10);
      final c0 = find.byType(OrderCard).evaluate().length;
      for (var i = 0; i < 4; i++) {
        await t.drag(find.byType(Scrollable).last, const Offset(0, -4000));
        await settle(t, 2);
        await t.fling(find.byType(Scrollable).last, const Offset(0, -4000), 4000);
        await settle(t, 3);
      }
      await shot(t, 'OR24');
      final c1 = find.byType(OrderCard).evaluate().length;
      final tt = cardTitles(t);
      final dup = tt.length - tt.toSet().length;
      return (c0 == 15 && c1 > c0 && dup == 0) ? null : 'до=$c0 после=$c1 дублей=$dup';
    });
  });
}
