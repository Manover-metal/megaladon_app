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
  final a = np(base, 0), b = np(base, 1), c = np(base, 2), d = np(base, 3), b2 = np(base, 4);

  testWidgets('PR2 password', (t) async {
    print('PHONES a=$a b=$b c=$c d=$d b2=$b2');
    await apiUser(a, 'Тест Аааа');
    await fresh(t, phone: a);
    await toProfile(t);
    await tapText(t, 'Изменить пароль');
    await cs(t, 'PR05', () async {
      await setF(t, tfs.at(0), 'wrongold123');
      await setF(t, tfs.at(1), 'newpass456');
      await setF(t, tfs.at(2), 'newpass456');
      await submit(t, 'Сохранить', 8);
      await shot(t, 'PR05');
      texts(t, 'PR05');
      final r = await apiLogin(a, demoPassword);
      final still = tfs.evaluate().length >= 3;
      return (still && r['_status'] == 200) ? 'OK: ошибка на скриншоте PR05.png' : 'still=$still api=${r['_status']}';
    });
    await cs(t, 'PR04', () async {
      await setF(t, tfs.at(0), demoPassword);
      await submit(t, 'Сохранить', 10);
      await shot(t, 'PR04');
      texts(t, 'PR04');
      final nw = await apiLogin(a, 'newpass456');
      final old = await apiLogin(a, demoPassword);
      return (nw['_status'] == 200 && old['_status'] != 200) ? null : 'new=${nw['_status']} old=${old['_status']}';
    });
  });

  testWidgets('PR2 phone', (t) async {
    await apiUser(b, 'Тест Бббб');
    await fresh(t, phone: b);
    await toProfile(t);
    await tapText(t, 'Изменить номер телефона');
    await cs(t, 'PR06', () async {
      await setF(t, tfs.at(0), b2);
      await setF(t, tfs.at(1), demoPassword);
      await submit(t, 'Отправить код', 8);
      await shot(t, 'PR06a');
      texts(t, 'PR06a');
      await enterPin(t, smsCode);
      await submit(t, 'Подтвердить', 10);
      await shot(t, 'PR06');
      texts(t, 'PR06');
      final r = await apiLogin(b2, demoPassword);
      return (r['_status'] == 200) ? null : 'api новый номер=${r['_status']}';
    });
  });

  testWidgets('PR2 executor', (t) async {
    final tc = await apiUser(c, 'Тест Ценн');
    await apiMakeExecutor(tc, 'ИП Ценн');
    await fresh(t, phone: c);
    await toProfile(t);
    await cs(t, 'PR08', () async {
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

  testWidgets('PR2 delete', (t) async {
    await apiUser(d, 'Тест Дддд');
    await fresh(t, phone: d);
    await toProfile(t);
    await cs(t, 'PR15', () async {
      await tapText(t, 'Удалить аккаунт');
      await shot(t, 'PR15a');
      await tapText(t, 'Отмена', 2.5);
      await shot(t, 'PR15');
      final r = await apiLogin(d, demoPassword);
      return (r['_status'] == 200 && has('Тест Дддд')) ? null : 'api=${r['_status']}';
    });
    await cs(t, 'PR16', () async {
      await tapText(t, 'Удалить аккаунт');
      await setF(t, tfs.last, demoPassword);
      await shot(t, 'PR16a');
      texts(t, 'PR16a');
      FocusManager.instance.primaryFocus?.unfocus();
      await settle(t, 1);
      await tap(t, find.descendant(of: find.byType(AlertDialog), matching: find.text('Удалить аккаунт')), 10);
      await shot(t, 'PR16');
      texts(t, 'PR16');
      final r = await apiLogin(d, demoPassword);
      return (r['_status'] != 200) ? null : 'вход старыми данными возможен: ${r['_status']}';
    });
  });

  testWidgets('PR2 lang kk', (t) async {
    await fresh(t);
    await cs(t, 'PR12', () async {
      await toSettings(t);
      await tapText(t, 'Язык');
      await tapText(t, 'Қазақша', 2.5);
      await shot(t, 'PR12_settings');
      texts(t, 'PR12settings');
      await openDrawer(t);
      await shot(t, 'PR12_drawer');
      texts(t, 'PR12drawer');
      await t.tapAt(const Offset(380, 400));
      await settle(t, 1);
      final w = t.view.physicalSize.width / t.view.devicePixelRatio;
      final h = t.view.physicalSize.height / t.view.devicePixelRatio;
      for (final i in [0, 1, 3]) {
        await t.tapAt(Offset(w * (i == 3 ? 0.9 : (0.1 + i * 0.2)), h - 45));
        await settle(t, 2.5);
        await shot(t, 'PR12_tab$i');
        texts(t, 'PR12tab$i');
      }
      t.element(find.byType(Scaffold).first).read<LocaleCubit>().change(const Locale('ru'));
      await settle(t, 1.5);
      return 'OK*: визуальный просмотр PR12_*.png';
    });
  });

  testWidgets('PR2 drawer', (t) async {
    await fresh(t, phone: '+77010000001');
    final items = {
      'Мои заказы': 'Мои заказы',
      'Мои объявления': 'Мои объявления',
      'Чаты': 'Чаты',
      'Заказы': 'Заказы',
      'Металлопрокат': 'Металлопрокат',
      'Торговая площадка': 'Объявления',
      'Регистрация исполнителя': 'Регистрация исполнителя',
      'Регистрация металопроката': 'Регистрация',
      'Настройки': 'Настройки',
    };
    var k = 0;
    for (final e in items.entries) {
      final id = 'PR18_${k++}';
      await cs(t, id, () async {
        if (find.byIcon(Icons.menu).evaluate().isEmpty) {
          await backBtn(t);
        }
        await openDrawer(t);
        if (k == 1) await shot(t, 'PR18_drawer');
        await tapText(t, e.key, 4);
        await shot(t, id);
        final ts = texts(t, id);
        final ok = ts.any((s) => s.contains(e.value));
        return ok ? 'OK*: ${e.key} -> ${ts.take(3).join('/')}' : 'нет «${e.value}»: ${ts.take(5)}';
      });
    }
  });

  testWidgets('PR2 profile', (t) async {
    await fresh(t, phone: '+77010000001');
    await cs(t, 'PR01', () async {
      await toProfile(t);
      await shot(t, 'PR01');
      return 'OK*: см. PR01.png';
    });
  });
}
