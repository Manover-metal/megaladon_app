// Помощники для OR/OF/E2E.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'mc.dart';
export 'mc.dart';

/// Категория по имени корня и листа: открыть выбор, зайти в корень, отметить лист, «Выбрать».
Future<void> pickCat(WidgetTester t, Finder picker, String root, String leaf) async {
  await tap(t, picker);
  await waitFor(t, find.text(root), 10);
  await tap(t, find.text(root).first, 1);
  await waitFor(t, find.text(leaf), 5);
  await tap(t, find.text(leaf).first, 0.8);
  await tap(t, find.byType(ElevatedButton).last, 1.5);
}

Future<void> openCreate(WidgetTester t) async {
  if (find.byIcon(Icons.add).evaluate().isEmpty) {
    await openDrawer(t);
    await tapText(t, 'Заказы', 2.5);
  }
  await tap(t, find.byIcon(Icons.add).first);
  await tapText(t, 'Заказ');
}

Future<void> toMyOrders(WidgetTester t) async {
  await openDrawer(t);
  await tapText(t, 'Мои заказы', 2.5);
}

Future<void> toFeed(WidgetTester t) async {
  await tap(t, find.text('Заказы').last, 2.5);
}

/// Заполняет форму заказа. null — не трогать поле.
Future<void> fillOrder(WidgetTester t,
    {String? title, String? desc, String? price, String? days, bool cat = true, bool city = true}) async {
  if (cat) await pickCat(t, find.byType(CategoryPicker).first, 'Механическая обработка', 'Токарная обработка');
  if (city) await pickCity(t, 'Астана');
  if (title != null) await setF(t, tfs.at(0), title);
  if (desc != null) await setF(t, tfs.at(1), desc);
  if (price != null) await setF(t, tfs.at(2), price);
  if (days != null) await setF(t, tfs.at(3), days);
}

List<String> allTexts(WidgetTester t) {
  final out = <String>[];
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = w.data ?? w.textSpan?.toPlainText() ?? '';
    if (s.isNotEmpty) out.add(s);
  }
  return out;
}

bool anyT(WidgetTester t, String sub) => allTexts(t).any((s) => s.contains(sub));

Future<Map<String, dynamic>> tokenOf(String phone) async {
  final r = await apiLogin(phone, demoPassword);
  return r;
}

Future<String> tok(String phone) async => (await apiLogin(phone, demoPassword))['token'] as String;
