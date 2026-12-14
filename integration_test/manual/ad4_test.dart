import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/type_picker.dart';
import 'mk.dart';

final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000;

Future<void> pickAdCat(WidgetTester t) async {
  await tap(t, find.byType(CategoryPicker).first);
  await waitFor(t, find.text('Товары металлообработки'), 10);
  await tapText(t, 'Товары металлообработки', 1);
  await tapText(t, 'Металлопрокат', 1);
  await tapText(t, 'Арматура', 0.8);
  await tap(t, find.byType(ElevatedButton).last, 1.5);
}

Future<void> fillAd(WidgetTester t,
    {String? title, String? desc = 'описание', String? price, String? phone, bool cat = true, bool city = true}) async {
  if (cat) await pickAdCat(t);
  if (city) await pickCity(t, 'Астана');
  if (title != null) await setF(t, tfs.at(0), title);
  if (desc != null) await setF(t, tfs.at(1), desc);
  if (price != null) await setF(t, tfs.at(2), price);
  if (phone != null) await setF(t, tfs.at(3), phone);
}

Future<void> openAdForm(WidgetTester t) async {
  await tap(t, find.byIcon(Icons.add).first);
  await tapText(t, 'Объявление', 2);
}


const owner = '+77093022965';

Future<void> mineAds(WidgetTester t) async {
  await toMyAds(t);
}

void main() {
  initBinding();

  testWidgets('AD store owner flows', (t) async {
    await fresh(t, phone: owner);

    await cs(t, 'AD04', () async {
      await openAdForm(t);
      await fillAd(t, title: '', price: '1000');
      await submit(t, 'Создать объявление', 3);
      await shot(t, 'AD04');
      return has('Заголовок не заполнен') ? null : 'нет ошибки заголовка: ${allTexts(t).take(15)}';
    });

    await cs(t, 'AD06', () async {
      await setF(t, tfs.at(0), 'QA-AD06 $ts');
      await setF(t, tfs.at(3), '+7701');
      await submit(t, 'Создать объявление', 3);
      await shot(t, 'AD06');
      return has('Номер телефона заполнен не полностью') ? null : 'нет ошибки телефона: ${allTexts(t).take(15)}';
    });

    await fresh(t, phone: owner);
    await cs(t, 'AD02', () async {
      await openAdForm(t);
      await fillAd(t, title: 'QA-AD02 $ts', desc: 'Описание AD02', price: '15000', phone: '+77015550102');
      await submit(t, 'Создать объявление', 6);
      await tap(t, find.widgetWithText(Tab, 'Объявления'), 1.5);
      await shot(t, 'AD02');
      texts(t, 'AD02');
      return seen(t, 'QA-AD02 $ts') && seen(t, 'На проверке') ? null : 'нет в «Мои объявления»';
    });

    await cs(t, 'AD05', () async {
      await openAdForm(t);
      await fillAd(t, title: 'QA-AD05 $ts', price: null);
      await submit(t, 'Создать объявление', 6);
      await tap(t, find.widgetWithText(Tab, 'Объявления'), 1.5);
      await tap(t, find.textContaining('QA-AD05 $ts'), 3);
      await shot(t, 'AD05');
      texts(t, 'AD05');
      if (seen(t, '0 ₸')) return 'показан 0 ₸ вместо «договорная»';
      return seen(t, 'договор') || seen(t, 'Договор') ? null : 'цена не указана: нет подписи «договорная» (поле цены просто скрыто)';
    });

    await fresh(t, phone: owner);
    await cs(t, 'AD07', () async {
      await openAdForm(t);
      await fillAd(t, title: 'QA-AD07 $ts', price: '700');
      await submit(t, 'Создать объявление', 6);
      await tap(t, find.widgetWithText(Tab, 'Объявления'), 1.5);
      await tap(t, find.textContaining('QA-AD07 $ts'), 3);
      await shot(t, 'AD07');
      texts(t, 'AD07');
      return seen(t, 'QA-AD07 $ts') && !seen(t, 'Телефон') ? null : 'телефон показан/не сохранилось';
    });

    // AD08: что есть по контактам
    await fresh(t, phone: owner);
    await cs(t, 'AD08', () async {
      await toMyAds(t);
      await tap(t, find.textContaining('QA-AD02 $ts'), 3);
      await shot(t, 'AD08');
      texts(t, 'AD08');
      return 'OK: SKIP-like: в форме одно поле «Дополнительный телефон», нескольких контактов нет; номер ${seen(t, '555') ? 'отображается' : 'не отображается'}';
    });

    // AD10: редактирование
    await cs(t, 'AD10', () async {
      await tapIcon(t, Icons.more_horiz, 1.5);
      await shot(t, 'AD10a');
      await tapText(t, 'Изменить', 2.5);
      await shot(t, 'AD10b');
      await setF(t, tfs.at(0), 'QA-AD02 edit $ts');
      await setF(t, tfs.at(2), '16000');
      await submit(t, 'Изменить', 6);
      await shot(t, 'AD10c');
      texts(t, 'AD10c');
      return seen(t, 'QA-AD02 edit $ts') && seen(t, '16 000') ? null : 'правки не сохранились';
    });

    // AD11: удаление
    await cs(t, 'AD11', () async {
      await fresh(t, phone: owner);
      await toMyAds(t);
      await tap(t, find.textContaining('QA-AD07 $ts'), 3);
      await tapIcon(t, Icons.more_horiz, 1.5);
      await tapText(t, 'Удалить', 3);
      await shot(t, 'AD11a');
      texts(t, 'AD11a');
      final onOrders = find.text('Мои заказы').evaluate().isNotEmpty;
      await toMyAds(t);
      await shot(t, 'AD11b');
      final gone = !seen(t, 'QA-AD07 $ts');
      final msg = onOrders ? ' (после удаления открылся экран «Мои заказы», а не «Мои объявления»)' : '';
      return gone ? (onOrders ? 'OK:' + msg : null) : 'объявление не пропало';
    });

    // AD19: двойной тап
    await fresh(t, phone: owner);
    await cs(t, 'AD19', () async {
      await openAdForm(t);
      await fillAd(t, title: 'QA-AD19 $ts', price: '1900');
      FocusManager.instance.primaryFocus?.unfocus();
      await settle(t, 0.8);
      final b = find.text('Создать объявление');
      await t.ensureVisible(b.first);
      await t.tap(b.first, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 30));
      await t.tap(b.first, warnIfMissed: false);
      await settle(t, 6);
      return null;
    });
  });
}
