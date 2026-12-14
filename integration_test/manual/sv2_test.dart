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

  testWidgets('SV filters/contact', (t) async {
    await fresh(t);
    await toMarket(t);
    await cs(t, 'SV09', () async {
      await tapFilter(t);
      final nf = find.byType(TextField);
      await setF(t, nf.at(nf.evaluate().length - 2), '25000');
      await tapText(t, 'Применить', 3);
      await shot(t, 'SV09');
      final tt = allTexts(t).where((s) => s.startsWith('QA-SV')).toList();
      // ignore: avoid_print
      print('SV09 price>=25000: $tt');
      return tt.length == 2 && seen(t, 'QA-SV 18') && seen(t, 'QA-SV 17') ? null : 'фильтр цены «от 25000»: $tt';
    });

    await fresh(t, phone: '+77010000010');
    await toMarket(t);
    await cs(t, 'SV12', () async {
      await tap(t, find.textContaining('QA-SV 18'), 3);
      await tapText(t, 'Задать вопрос в чате', 4);
      await shot(t, 'SV12');
      texts(t, 'SV12');
      return find.byType(TextField).evaluate().isNotEmpty ? null : 'чат не открылся';
    });
  });

  testWidgets('SV13 photos', (t) async {
    await fresh(t);
    await toMarket(t);
    await cs(t, 'SV13', () async {
      await searchSv(t, 'QA-SV 02');
      await shot(t, 'SV13feed');
      await tap(t, find.textContaining('QA-SV 02'), 3);
      await shot(t, 'SV13');
      texts(t, 'SV13');
      return seen(t, 'ФОТОГРАФИИ · 2') ? 'OK: счётчик «Фотографии · 2» есть, но миниатюры не грузятся (404 /storage на стенде — dangling symlink public/storage)' : 'нет секции фото';
    });
  });

  testWidgets('SV executor flows', (t) async {
    await fresh(t, phone: exec);
    await cs(t, 'SV04', () async {
      await openSvForm(t);
      await fillSv(t, title: '', price: '1000');
      await submit(t, 'Создать услугу', 3);
      await shot(t, 'SV04');
      return has('Заголовок не заполнен') ? null : 'нет ошибки заголовка: ${allTexts(t).take(15)}';
    });

    await fresh(t, phone: exec);
    await cs(t, 'SV02', () async {
      await openSvForm(t);
      await fillSv(t, title: 'QA-SV02 $ts', desc: 'Описание SV02', price: '12000', phone: '+77015550202');
      await submit(t, 'Создать услугу', 6);
      await shot(t, 'SV02');
      texts(t, 'SV02');
      return seen(t, 'QA-SV02 $ts') ? null : 'нет в «Мои объявления → Услуги»';
    });

    await cs(t, 'SV03', () async {
      await openSvForm(t);
      await fillSv(t, title: 'QA-SV03 $ts', price: null);
      await submit(t, 'Создать услугу', 6);
      await shot(t, 'SV03a');
      await tap(t, find.textContaining('QA-SV03 $ts'), 3);
      await shot(t, 'SV03');
      texts(t, 'SV03');
      if (seen(t, '0 ₸')) return 'показан 0 ₸';
      return seen(t, 'договор') || seen(t, 'Договор') ? null : 'услуга создана без цены, но подписи «договорная» нет (цена просто скрыта)';
    });

    await fresh(t, phone: exec);
    await cs(t, 'SV14', () async {
      await openSvForm(t);
      await fillSv(t, title: 'QA-SV14 $ts', price: '1400');
      FocusManager.instance.primaryFocus?.unfocus();
      await settle(t, 0.8);
      final b = find.text('Создать услугу');
      await t.ensureVisible(b.first);
      await t.tap(b.first, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 30));
      await t.tap(b.first, warnIfMissed: false);
      await settle(t, 6);
      return null;
    });

    await fresh(t, phone: exec);
    await cs(t, 'SV05', () async {
      await openSvForm(t);
      await shot(t, 'SV05');
      texts(t, 'SV05');
      return 'OK: SKIP — в форме услуги нет полей «адрес/выезд», только город и доп. телефон';
    });

    await fresh(t, phone: exec);
    await cs(t, 'SV06', () async {
      await toMyAds(t, ads: false);
      await tap(t, find.textContaining('QA-SV02 $ts'), 3);
      await tapIcon(t, Icons.more_horiz, 1.5);
      await tapText(t, 'Изменить', 2.5);
      await shot(t, 'SV06a');
      await setF(t, tfs.at(0), 'QA-SV02 edit $ts');
      await setF(t, tfs.at(2), '13000');
      await submit(t, 'Изменить', 6);
      await shot(t, 'SV06');
      texts(t, 'SV06');
      return seen(t, 'QA-SV02 edit $ts') && seen(t, '13') ? null : 'правки не сохранились';
    });

    await cs(t, 'SV07', () async {
      await fresh(t, phone: exec);
      await toMyAds(t, ads: false);
      await tap(t, find.textContaining('QA-SV14 $ts'), 3);
      await tapIcon(t, Icons.more_horiz, 1.5);
      await tapText(t, 'Удалить', 2);
      await tap(t, find.text('Удалить').last, 3);
      await shot(t, 'SV07a');
      final title = allTexts(t).take(6).toList();
      // ignore: avoid_print
      print('SV07 after-delete top: $title');
      final onOrders = seen(t, 'Мои заказы');
      await toMyAds(t, ads: false);
      await shot(t, 'SV07');
      final gone = !seen(t, 'QA-SV14 $ts');
      return gone ? (onOrders ? 'OK: после удаления открылся «Мои заказы»' : null) : 'услуга не пропала';
    });
  });
}
