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

void main() {
  initBinding();
  testWidgets('AD09 photos, AD11 delete', (t) async {
    await fresh(t);
    await toMarket(t, ads: true);
    await cs(t, 'AD09', () async {
      await tapFilter(t);
      await setF(t, tfs.first, 'QA-AD 02');
      await tapText(t, 'Применить', 3);
      await shot(t, 'AD09feed');
      await tap(t, find.textContaining('QA-AD 02'), 3);
      await shot(t, 'AD09');
      texts(t, 'AD09');
      final cnt = seen(t, 'ФОТОГРАФИИ · 3');
      final imgs = find.byType(Image, skipOffstage: false).evaluate().length;
      // ignore: avoid_print
      print('AD09 images=$imgs');
      await tap(t, find.byType(GestureDetector).evaluate().isEmpty ? find.byType(Image).first : find.byType(Image).first, 2.5);
      await shot(t, 'AD09v');
      texts(t, 'AD09v');
      return cnt ? null : 'нет заголовка «Фотографии · 3»';
    });

    await fresh(t, phone: owner);
    await cs(t, 'AD11', () async {
      await toMyAds(t);
      await tap(t, find.textContaining('QA-AD19'), 3);
      await tapIcon(t, Icons.more_horiz, 1.5);
      await tapText(t, 'Удалить', 2);
      await shot(t, 'AD11a');
      await tap(t, find.text('Удалить').last, 3);
      await shot(t, 'AD11a2');
      texts(t, 'AD11a2');
      final onOrders = find.text('Мои заказы').evaluate().isNotEmpty;
      await toMyAds(t);
      await shot(t, 'AD11b');
      final gone = !seen(t, 'QA-AD19');
      return gone ? (onOrders ? 'OK: после удаления открывается «Мои заказы», а не «Мои объявления»' : null) : 'объявление не пропало';
    });
  });
}
