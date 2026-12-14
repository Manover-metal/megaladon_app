import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/card/ad_card.dart';
import 'mk.dart';

Future<void> openFilter(WidgetTester t) async {
  await tapFilter(t);
}

void main() {
  initBinding();

  testWidgets('AD guest/customer views', (t) async {
    await fresh(t);
    await toMarket(t, ads: true);

    // AD14: поиск
    await cs(t, 'AD14', () async {
      await openFilter(t);
      await shot(t, 'AD14f');
      texts(t, 'AD14f');
      await setF(t, tfs.first, 'QA-AD 03');
      await tapText(t, 'Применить', 3);
      texts(t, 'AD14s');
      await shot(t, 'AD14s');
      final onlyOne = seen(t, 'QA-AD 03') && !seen(t, 'QA-AD 04') && !seen(t, 'QA-AD 22');
      if (!onlyOne) return 'поиск не сузил ленту';
      // сброс и сортировка по цене
      await openFilter(t);
      await tapText(t, 'Сбросить', 1);
      await tapText(t, 'Сначала дешёвые', 1);
      await tapText(t, 'Применить', 3);
      final tt = allTexts(t).where((s) => s.startsWith('QA-AD')).toList();
      // ignore: avoid_print
      print('AD14 asc: $tt');
      await shot(t, 'AD14asc');
      if (tt.isEmpty) return 'пусто после сортировки';
      return null;
    });

    // AD12: детали гостем (объявление 03 с доп. телефоном)
    await cs(t, 'AD12', () async {
      await openFilter(t);
      await tapText(t, 'Сбросить', 1);
      await setF(t, tfs.first, 'QA-AD 03');
      await tapText(t, 'Применить', 3);
      await tap(t, find.textContaining('QA-AD 03'), 3);
      await shot(t, 'AD12');
      texts(t, 'AD12');
      final masked = seen(t, 'Войдите, чтобы увидеть номер');
      final raw = seen(t, '555') && !masked;
      if (raw) return 'гостю виден полный номер';
      if (!masked) return 'нет ни номера, ни подсказки входа';
      return null;
    });

    // AD20: профиль продавца
    await cs(t, 'AD20', () async {
      await tap(t, find.textContaining('QA Seller2'), 3);
      await shot(t, 'AD20');
      texts(t, 'AD20');
      return seen(t, 'QA Seller2') && find.text('Продавец').evaluate().isEmpty ? null : 'профиль не открылся';
    });

    // AD13: фильтр по категории
    await fresh(t);
    await toMarket(t, ads: true);
    await cs(t, 'AD13', () async {
      await openFilter(t);
      await tapText(t, 'Выберите категорию', 1.5);
      texts(t, 'AD13c');
      await shot(t, 'AD13c');
      await tapText(t, 'Товары металлообработки', 1);
      texts(t, 'AD13c2');
      await tapText(t, 'Металлопрокат', 1);
      await tapText(t, 'Арматура', 0.8);
      await tap(t, find.byType(ElevatedButton).last, 1.5);
      await tapText(t, 'Применить', 3);
      await shot(t, 'AD13');
      final tt = allTexts(t).where((s) => s.startsWith('QA-AD')).toList();
      // ignore: avoid_print
      print('AD13: $tt');
      final bad = allTexts(t).where((s) => s == 'Листовой металл' || s == 'Металлические трубы').toList();
      if (tt.isEmpty) return 'пусто';
      return bad.isEmpty && !seen(t, 'QA-AD 21') ? null : 'в ленте есть другие категории: $bad';
    });

    // AD15: пагинация реальным скроллом
    await fresh(t);
    await toMarket(t, ads: true);
    await cs(t, 'AD15', () async {
      final before = allTexts(t).where((s) => s.startsWith('QA-AD')).length;
      for (var i = 0; i < 5; i++) {
        await t.drag(find.byType(AdCard).first, const Offset(0, -2500), warnIfMissed: false);
        await settle(t, 2.5);
      }
      final tt = allTexts(t).where((s) => s.startsWith('QA-AD')).toList();
      // ignore: avoid_print
      print('AD15 before=$before after=${tt.length} dups=${tt.length - tt.toSet().length}');
      await shot(t, 'AD15');
      if (tt.length - tt.toSet().length > 0) return 'дубли: ${tt.length - tt.toSet().length}';
      return tt.toSet().length == 22 ? null : 'загружено ${tt.toSet().length} из 22 (до скролла $before)';
    });

    // AD17: чужое объявление, заказчик
    await fresh(t, phone: '+77010000010');
    await toMarket(t, ads: true);
    await cs(t, 'AD17', () async {
      await tap(t, find.textContaining('QA-AD 22'), 3);
      final noInline = !has('Изменить') && !has('Удалить');
      await tapIcon(t, Icons.more_horiz, 1.5);
      await shot(t, 'AD17');
      texts(t, 'AD17');
      return noInline && !has('Изменить') && !has('Удалить') ? null : 'у чужого есть изменить/удалить';
    });

    // AD03: создание заказчиком
    await fresh(t, phone: '+77010000010');
    await cs(t, 'AD03', () async {
      await openCreate0(t);
      await shot(t, 'AD03s');
      texts(t, 'AD03s');
      return null;
    });
  });
}

Future<void> openCreate0(WidgetTester t) async {
  await tap(t, find.byIcon(Icons.add).first);
}
