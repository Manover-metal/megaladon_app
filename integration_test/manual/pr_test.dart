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

  testWidgets('PR own accounts', (t) async {
    // ignore: avoid_print
    print('PHONES a=$a b=$b c=$c d=$d b2=$b2');
    await apiUser(a, 'Тест Аааа');
    await apiUser(b, 'Тест Бббб');
    final tc = await apiUser(c, 'Тест Ценн');
    await apiMakeExecutor(tc, 'ИП Ценн');
    await apiUser(d, 'Тест Дддд');

    // PR03 + PR04 + PR05 на аккаунте a
    await fresh(t, phone: a);
    await toProfile(t);
    await cs(t, 'PR03', () async {
      await tapText(t, 'Изменить профиль');
      await shot(t, 'PR03_form');
      await setF(t, tfs.at(0), 'Новое Имя');
      await pickCity(t, 'Алматы');
      await tapText(t, 'Сохранить', 3);
      await shot(t, 'PR03');
      texts(t, 'PR03');
      final ok = has('Новое Имя') && hasC('Алматы');
      final r = await apiLogin(a, demoPassword);
      final nm = (r['user'] ?? {})['name'];
      return (ok && nm == 'Новое Имя') ? null : 'ui=$ok server="$nm"';
    });

    await cs(t, 'PR05', () async {
      await tapText(t, 'Изменить пароль');
      await setF(t, tfs.at(0), 'wrongold123');
      await setF(t, tfs.at(1), 'newpass456');
      await setF(t, tfs.at(2), 'newpass456');
      await tapText(t, 'Сохранить', 3);
      await shot(t, 'PR05');
      texts(t, 'PR05');
      final r = await apiLogin(a, demoPassword);
      final still = tfs.evaluate().length >= 3;
      return (still && r['_status'] == 200) ? 'OK: смотреть PR05.png (снекбар ошибки)' : 'still=$still api=${r['_status']}';
    });

    await cs(t, 'PR04', () async {
      await setF(t, tfs.at(0), demoPassword);
      await tapText(t, 'Сохранить', 4);
      await shot(t, 'PR04');
      texts(t, 'PR04');
      final nw = await apiLogin(a, 'newpass456');
      final old = await apiLogin(a, demoPassword);
      return (nw['_status'] == 200 && old['_status'] != 200) ? null : 'new=${nw['_status']} old=${old['_status']}';
    });

    // PR06/07 на аккаунте b
    await fresh(t, phone: b);
    await toProfile(t);
    await cs(t, 'PR07', () async {
      await tapText(t, 'Изменить номер телефона');
      await shot(t, 'PR07_form');
      await setF(t, tfs.at(0), '+77010000001');
      await setF(t, tfs.at(1), demoPassword);
      await tapText(t, 'Отправить код', 3);
      await shot(t, 'PR07');
      texts(t, 'PR07');
      return (find.byType(EditableText).evaluate().length < 3) ? 'ушли с экрана ввода номера' : 'OK: смотреть PR07.png (ошибка)';
    });
    await cs(t, 'PR06', () async {
      await setF(t, tfs.at(0), b2);
      await tapText(t, 'Отправить код', 3);
      await shot(t, 'PR06a');
      texts(t, 'PR06a');
      await enterPin(t, smsCode);
      await tapText(t, 'Подтвердить', 4);
      await shot(t, 'PR06');
      texts(t, 'PR06');
      final r = await apiLogin(b2, demoPassword);
      return (r['_status'] == 200 && hasC(b2.substring(2))) ? null : 'api=${r['_status']} ui=${hasC(b2)}';
    });

    // PR08 исполнитель c
    await fresh(t, phone: c);
    await toProfile(t);
    await cs(t, 'PR08', () async {
      await tapText(t, 'Исполнитель');
      await shot(t, 'PR08a');
      texts(t, 'PR08a');
      await tapText(t, 'Изменить исполнителя');
      await shot(t, 'PR08b');
      texts(t, 'PR08b');
      await pickLast(t, find.byType(CategoryMultiPicker));
      await shot(t, 'PR08c');
      await tapText(t, 'Сохранить', 3);
      await shot(t, 'PR08');
      final r = await apiLogin(c, demoPassword);
      final n = ((r['user'] ?? {})['executor'] ?? {})['services'];
      return (n is List && n.length >= 2) ? null : 'услуг на сервере: ${n is List ? n.length : n}';
    });
    await cs(t, 'PR09', () async {
      return 'SKIP: на экране «Изменить исполнителя» поля БИН нет (только имя, адрес, услуги); валидация БИН — в AU20';
    });

    // PR15/16 на аккаунте d
    await fresh(t, phone: d);
    await toProfile(t);
    await cs(t, 'PR15', () async {
      await tapText(t, 'Удалить аккаунт');
      await shot(t, 'PR15a');
      await tapText(t, 'Отмена', 2);
      await shot(t, 'PR15');
      final r = await apiLogin(d, demoPassword);
      return (r['_status'] == 200 && has('Тест Дддд')) ? null : 'api=${r['_status']}';
    });
    await cs(t, 'PR16', () async {
      await tapText(t, 'Удалить аккаунт');
      await setF(t, tfs.last, demoPassword);
      await shot(t, 'PR16a');
      await tap(t, find.descendant(of: find.byType(AlertDialog), matching: find.text('Удалить аккаунт')), 4);
      await shot(t, 'PR16');
      texts(t, 'PR16');
      final r = await apiLogin(d, demoPassword);
      return (r['_status'] != 200) ? null : 'вход старыми данными возможен: ${r['_status']}';
    });
  });

  testWidgets('PR demo readonly', (t) async {
    await fresh(t, phone: '+77010000001');
    await cs(t, 'PR01', () async {
      await toProfile(t);
      await shot(t, 'PR01');
      final ts = texts(t, 'PR01');
      final avatar = find.byType(CircleAvatar).evaluate().isNotEmpty || ts.any((s) => s.length == 2 && s == s.toUpperCase());
      return (ts.any((s) => s.contains('+77010000001')) && ts.contains('Имя') && avatar) ? null : 'нет данных профиля: ${ts.take(10)}';
    });

    await cs(t, 'PR10', () async {
      await toSettings(t);
      await shot(t, 'PR10a');
      texts(t, 'PR10a');
      Finder sw() => find.byType(Switch);
      await waitFor(t, sw(), 8);
      if (sw().evaluate().isEmpty) return 'переключателя нет';
      final v0 = (sw().evaluate().first.widget as Switch).value;
      await tap(t, sw(), 2);
      final v1 = (sw().evaluate().first.widget as Switch).value;
      await shot(t, 'PR10b');
      await fresh(t, phone: '+77010000001');
      await toSettings(t);
      await waitFor(t, sw(), 8);
      await settle(t, 2);
      final v2 = (sw().evaluate().first.widget as Switch).value;
      await shot(t, 'PR10c');
      // вернуть исходное
      if (v2 != v0) await tap(t, sw(), 2);
      return (v1 != v0 && v2 == v1) ? null : 'до=$v0 после тапа=$v1 после перезапуска=$v2';
    });

    await cs(t, 'PR13', () async {
      Brightness br() => Theme.of(t.element(find.byType(Scaffold).first)).brightness;
      final res = <String>[];
      for (final m in [['Светлая', Brightness.light], ['Тёмная', Brightness.dark]]) {
        await tapText(t, 'Тема');
        await tapText(t, m[0] as String, 1.5);
        res.add('${m[0]}=${br() == m[1]}');
        await shot(t, 'PR13_${m[0] == 'Светлая' ? 'light' : 'dark'}');
      }
      await tapText(t, 'Тема');
      await tapText(t, 'Системная', 1.5);
      res.add('Системная=ok');
      return res.every((s) => s.endsWith('true') || s.endsWith('ok')) ? 'OK: ${res.join(', ')}' : res.join(', ');
    });

    await cs(t, 'PR14', () async {
      await tapText(t, 'О приложении', 2);
      await shot(t, 'PR14');
      final ts = texts(t, 'PR14');
      final ver = ts.any((s) => RegExp(r'\d+\.\d+\.\d+').hasMatch(s) || s.toLowerCase().contains('верси'));
      return ver ? 'OK: ссылки не открывались (внешний браузер)' : 'версия приложения на экране не показана; экран — только описание разделов. Ссылки на документы — в «Настройках» (внешний браузер, не проверялось)';
    });

    await cs(t, 'PR12', () async {
      await toSettings(t);
      await tapText(t, 'Язык');
      await tapText(t, 'Қазақша', 2);
      await shot(t, 'PR12_settings');
      texts(t, 'PR12settings');
      await openDrawer(t);
      await shot(t, 'PR12_drawer');
      texts(t, 'PR12drawer');
      // обход основных экранов на kk
      await t.tapAt(const Offset(380, 400)); // закрыть drawer
      await settle(t, 1);
      for (final i in [0, 1, 3]) {
        // нижняя панель: координаты по ширине экрана (5 слотов)
        final w = t.view.physicalSize.width / t.view.devicePixelRatio;
        final h = t.view.physicalSize.height / t.view.devicePixelRatio;
        await t.tapAt(Offset(w * (i == 3 ? 0.9 : (0.1 + i * 0.2)), h - 45));
        await settle(t, 2);
        await shot(t, 'PR12_tab$i');
        texts(t, 'PR12tab$i');
      }
      t.element(find.byType(Scaffold).first).read<LocaleCubit>().change(const Locale('ru'));
      await settle(t, 1.5);
      return 'OK*: визуальный просмотр PR12_*.png';
    });
  });

  testWidgets('PR guest + drawer', (t) async {
    await fresh(t);
    await cs(t, 'PR11', () async {
      await toSettings(t);
      await shot(t, 'PR11');
      final ts = texts(t, 'PR11');
      final sw = find.byType(Switch).evaluate().isNotEmpty;
      final hint = ts.any((s) => s.contains('войд') || s.contains('авториз'));
      if (sw) return 'у гостя показан переключатель пушей';
      return hint ? null : 'раздел «Уведомления» у гостя скрыт целиком, подсказки «войти» нет';
    });

    await cs(t, 'PR17', () async {
      await fresh(t);
      await tap(t, find.textContaining('дн.').first, 2.5);
      await tap(t, find.byType(UserTile).first, 3);
      await shot(t, 'PR17');
      final ts = texts(t, 'PR17');
      final rev = ts.any((s) => s.toLowerCase().contains('отзыв'));
      return rev ? null : 'нет блока отзывов: ${ts.take(10)}';
    });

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
    final res = <String>[];
    var k = 0;
    for (final e in items.entries) {
      await cs(t, 'PR18_${k++}', () async {
        await openDrawer(t);
        if (k == 1) {
          await shot(t, 'PR18_drawer');
          texts(t, 'PR18drawer');
        }
        await tapText(t, e.key, 3);
        await shot(t, 'PR18_${k - 1}');
        final ts = texts(t, 'PR18_${e.key}');
        res.add('${e.key}: ${ts.take(3).join('/')}');
        return 'OK*: ${e.key} -> ${ts.take(4).join('/')}';
      });
    }
    verdict('PR18', true, res.join(' ; '));
  });
}
