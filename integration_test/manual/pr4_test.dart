import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/logic/locale/locale_cubit.dart';
import 'package:megaladon/presentation/widgets/tiles/user_tile.dart';
import 'mc.dart';

Future<void> toSettings(WidgetTester t) async {
  await openDrawer(t);
  await tapText(t, 'Настройки');
}

Future<void> toProfile(WidgetTester t) async {
  await tap(t, find.text('Профиль').last, 2.5);
}

Future<void> pickLast(WidgetTester t, Finder picker) async {
  await tap(t, picker);
  for (var i = 0; i < 4; i++) {
    final br = find.ancestor(
        of: find.byIcon(Icons.chevron_right), matching: find.byType(ListTile));
    if (br.evaluate().isEmpty) break;
    await tap(t, br.last, 1);
  }
  await tap(t, find.byType(Checkbox).last, 0.5);
  await tap(t, find.byType(ElevatedButton).last, 1.5);
}

void main() {
  initBinding();
  final base = newBase();
  final c = np(base, 2), d = np(base, 3);

  testWidgets('PR3 executor', (t) async {
    print('PHONES c=$c');
    final tc = await apiUser(c, 'Тест Ценн');
    final er = await apiMakeExecutor(tc, 'ИП Ценн');
    print('MKEXEC ${er['_status']}');
    await fresh(t, phone: c);
    await toProfile(t);
    await cs(t, 'PR08', () async {
      await waitFor(t, find.text('Исполнитель'), 15);
      await shot(t, 'PR08a');
      texts(t, 'PR08a');
      await tapText(t, 'Исполнитель');
      await tapText(t, 'Изменить исполнителя');
      await shot(t, 'PR08b');
      texts(t, 'PR08b');
      await pickLast(t, find.byType(CategoryMultiPicker));
      await shot(t, 'PR08c');
      await submit(t, 'Сохранить', 10);
      await shot(t, 'PR08');
      final r = await apiLogin(c, demoPassword);
      final n = ((r['user'] ?? {})['executor'] ?? {})['services'];
      return (n is List && n.length >= 2) ? null : 'услуг на сервере: ${n is List ? n.length : n}';
    });
  });

  final items = {
    'Заказы': 'Заказы',
  };
  var k = 0;
  for (final e in items.entries) {
    final id = 'PR18_3b'; k++;
    testWidgets('PR3 drawer $id', (t) async {
      await fresh(t, phone: '+77010000001');
      await cs(t, id, () async {
        await openDrawer(t);
        await tapText(t, e.key, 9);
        await shot(t, id);
        final ts = texts(t, id);
        final ok = ts.any((s) => s.contains(e.value));
        return ok ? 'OK*: ${e.key} -> ${ts.take(3).join('/')}' : 'нет «${e.value}»: ${ts.take(5)}';
      });
    });
  }
}
