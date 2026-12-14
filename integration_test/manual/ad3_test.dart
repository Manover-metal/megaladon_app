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

void main() {
  initBinding();
  final base = DateTime.now().millisecondsSinceEpoch ~/ 1000 % 9000 * 10 + 5;
  final owner = np2(base);

  testWidgets('AD03 customer creates advert', (t) async {
    await fresh(t, phone: '+77010000010');
    await cs(t, 'AD03', () async {
      await tap(t, find.byIcon(Icons.add).first);
      texts(t, 'AD03sheet');
      await shot(t, 'AD03sheet');
      final hasService = has('Услуга');
      await tapText(t, 'Объявление', 2);
      await fillAd(t, title: 'QA-AD03 $ts', price: '5000');
      await shot(t, 'AD03form');
      await submit(t, 'Создать объявление', 6);
      await shot(t, 'AD03');
      await tap(t, find.widgetWithText(Tab, 'Объявления'), 1.5);
      await shot(t, 'AD03mine');
      texts(t, 'AD03after');
      final ok = seen(t, 'QA-AD03 $ts');
      return ok ? (hasService ? 'OK: но пункт «Услуга» виден заказчику' : null) : 'объявление заказчика не создалось/не показано';
    });
  });

  testWidgets('store registration + ads', (t) async {
    final tk = await apiUser(owner, 'QA Store Owner');
    // ignore: avoid_print
    print('OWNER $owner token=${tk.isNotEmpty}');
    await fresh(t, phone: owner);
    await cs(t, 'ST_REG', () async {
      await openDrawer(t);
      await tapText(t, 'Регистрация металопроката', 3);
      await shot(t, 'ST_REG0');
      texts(t, 'ST_REG0');
      await setF(t, tfs.at(0), 'QA-ST Гамма $ts');
      await tap(t, find.byType(TypePicker), 1.5);
      texts(t, 'typesel');
      await tap(t, find.byType(ListTile).first, 0.8);
      await tap(t, find.byType(ElevatedButton).last, 1.5);
      await setF(t, tfs.at(1), '${100000000000 + ts % 899999999999}'.substring(0, 12));
      await setF(t, tfs.at(2), 'Астана, ул. Гамма 3');
      await pickCity(t, 'Астана');
      await tapText(t, 'Добавить Контакт', 1);
      await setF(t, tfs.at(3), '+77015556677');
      await setF(t, tfs.at(4), 'Менеджер');
      await shot(t, 'ST_REG1');
      await submit(t, 'Зарегистрироваться', 6);
      await shot(t, 'ST_REG2');
      texts(t, 'ST_REG2');
      return null;
    });
  });
}

String np2(int base) => '+770930${base.toString().padLeft(5, '0')}';
