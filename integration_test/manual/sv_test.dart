import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/card/service_card.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'mk.dart';

final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000;
const exec = '+77020000007';

Future<void> fillSv(WidgetTester t,
    {String? title, String? desc = 'описание', String? price, String? phone, bool cat = true, bool city = true}) async {
  if (cat) await pickAny(t, find.byType(CategoryMultiPicker));
  if (city) await pickCity(t, 'Астана');
  if (title != null) await setF(t, tfs.at(0), title);
  if (desc != null) await setF(t, tfs.at(1), desc);
  if (price != null) await setF(t, tfs.at(2), price);
  if (phone != null) await setF(t, tfs.at(3), phone);
}

Future<void> openSvForm(WidgetTester t) async {
  await tap(t, find.byIcon(Icons.add).first);
  await tapText(t, 'Услуга', 2);
}

Future<void> searchSv(WidgetTester t, String q) async {
  await tapFilter(t);
  await setF(t, tfs.first, q);
  await tapText(t, 'Применить', 3);
}

void main() {
  initBinding();

  testWidgets('SV guest/customer', (t) async {
    await fresh(t);
    await toMarket(t);
    await cs(t, 'SV01', () async {
      await shot(t, 'SV01');
      texts(t, 'SV01');
      return seen(t, 'QA-SV 18') ? null : 'нет услуг в ленте';
    });
    await cs(t, 'SV10', () async {
      for (var i = 0; i < 5; i++) {
        await t.drag(find.byType(ServiceCard).first, const Offset(0, -2500), warnIfMissed: false);
        await settle(t, 2.5);
      }
      final tt = allTexts(t).where((s) => s.startsWith('QA-SV')).toList();
      // ignore: avoid_print
      print('SV10 count=${tt.toSet().length} dups=${tt.length - tt.toSet().length}');
      await shot(t, 'SV10');
      if (tt.length != tt.toSet().length) return 'дубли';
      return tt.toSet().length == 18 ? null : 'загружено ${tt.toSet().length} из 18';
    });

    await fresh(t);
    await toMarket(t);
    await cs(t, 'SV08', () async {
      await searchSv(t, 'QA-SV 03');
      await tap(t, find.textContaining('QA-SV 03'), 3);
      await shot(t, 'SV08');
      texts(t, 'SV08');
      return seen(t, 'QA-SV 03') && seen(t, 'Услуга') ? null : 'детали не открылись';
    });

    await fresh(t);
    await toMarket(t);
    await cs(t, 'SV09', () async {
      // фильтр по цене от 25000 -> 17 и 18 услуги (25500, 27000)
      await tapFilter(t);
      final nf = find.byType(TextField);
      await shot(t, 'SV09f');
      texts(t, 'SV09f');
      await setF(t, nf.at(1), '25000');
      await tapText(t, 'Применить', 3);
      await shot(t, 'SV09');
      final tt = allTexts(t).where((s) => s.startsWith('QA-SV')).toList();
      // ignore: avoid_print
      print('SV09 price>=25000: $tt');
      if (tt.isEmpty) return 'пусто';
      return tt.length <= 2 && !seen(t, 'QA-SV 01 ') ? null : 'фильтр цены не сработал: $tt';
    });

    // фильтр категории: Фрезерная (чётные i: cat=2? нечётные=3)
    await cs(t, 'SV09b', () async {
      await tapFilter(t);
      await tapText(t, 'Сбросить', 1);
      await tap(t, find.text('Все').first, 1.5);
      await tapText(t, 'Механическая обработка', 1);
      await tapText(t, 'Фрезерная обработка', 0.8);
      await tap(t, find.byType(ElevatedButton).last, 1.5);
      await tapText(t, 'Применить', 3);
      await shot(t, 'SV09b');
      final tt = allTexts(t).where((s) => s.startsWith('QA-SV')).toList();
      final other = allTexts(t).where((s) => s == 'Токарная обработка').toList();
      // ignore: avoid_print
      print('SV09b: $tt other=$other');
      return tt.isNotEmpty && other.isEmpty ? null : 'категория не отфильтровала: $tt / $other';
    });

    await fresh(t, phone: '+77010000010');
    await toMarket(t);
    await cs(t, 'SV11', () async {
      await tap(t, find.textContaining('QA-SV 18'), 3);
      final noInline = !has('Изменить') && !has('Удалить');
      await tapIcon(t, Icons.more_horiz, 1.5);
      await shot(t, 'SV11');
      return noInline && !has('Изменить') && !has('Удалить') ? null : 'у чужой услуги есть изменить/удалить';
    });
    await cs(t, 'SV12', () async {
      texts(t, 'SV12a');
      FocusManager.instance.primaryFocus?.unfocus();
      await t.pageBack();
      await settle(t, 1);
      await tapText(t, 'Задать вопрос в чате', 4);
      await shot(t, 'SV12');
      texts(t, 'SV12');
      return find.byType(TextField).evaluate().isNotEmpty ? null : 'чат не открылся';
    });
  });
}
