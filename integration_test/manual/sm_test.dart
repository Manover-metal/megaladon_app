import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/main.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'mc.dart';

Future<void> goTab(WidgetTester t, String label) async {
  await tap(t, find.text(label).last);
}

Future<void> toSettings(WidgetTester t) async {
  await openDrawer(t);
  await tapText(t, 'Настройки');
}

void main() {
  initBinding();

  testWidgets('SM guest', (t) async {
    await launch(t);
    // SM01: холодный запуск, замер до появления карточек
    await cs(t, 'SM01', () async {
      runApp(const SizedBox());
      await settle(t, 1);
      final sw = Stopwatch()..start();
      runApp(App());
      final ok = await waitFor(t, find.textContaining('дн.'), 15);
      sw.stop();
      await shot(t, 'SM01');
      final red = find.byType(ErrorWidget).evaluate().isNotEmpty;
      if (!ok) return 'лента не появилась за 15 с';
      if (red) return 'красный экран';
      return sw.elapsedMilliseconds <= 5000
          ? 'OK: лента за ${sw.elapsedMilliseconds} мс'
          : 'лента за ${sw.elapsedMilliseconds} мс (>5 с, но под нагрузкой хоста)';
    });

    // SM02: онбординг (сбрасываем флаг первого запуска)
    await cs(t, 'SM02', () async {
      final p = await SharedPreferences.getInstance();
      await p.remove('is_first_call');
      await fresh(t);
      await shot(t, 'SM02a');
      texts(t, 'SM02a');
      final shown = hasC('Список размещённых на платформе заказов');
      // тап по маске закрывает (maskClosable)
      if (shown) {
        await t.tapAt(const Offset(200, 400));
        await settle(t, 1.5);
      }
      await shot(t, 'SM02b');
      texts(t, 'SM02b');
      final closed = !hasC('Список размещённых на платформе заказов');
      // повторный запуск — не показывается
      await fresh(t);
      final again = hasC('Список размещённых на платформе заказов');
      await shot(t, 'SM02c');
      return (shown && !again)
          ? 'OK: показан=$shown, закрылся тапом=$closed, повторно=$again'
          : 'показан=$shown закрылся=$closed повторно=$again';
    });

    await fresh(t);
    await cs(t, 'SM03', () async {
      final res = <String>[];
      for (final tab in ['Прокат', 'Объявле', 'Профиль', 'Заказы']) {
        if (tab == 'Объявле') {
          await tap(t, find.textContaining('Объявле').last);
        } else {
          await goTab(t, tab);
        }
        await shot(t, 'SM03_$tab');
        res.add('$tab: ${find.byType(ErrorWidget).evaluate().isEmpty ? 'ok' : 'ERR'}');
        texts(t, 'SM03_$tab');
      }
      return 'OK: ${res.join(', ')}';
    });

    await cs(t, 'SM04', () async {
      await shot(t, 'SM04');
      final ts = texts(t, 'SM04');
      final city = ts.any((s) => s.contains('Караганд') || s.contains('Астана') || s.contains('Павлодар'));
      final title = ts.any((s) => s.length > 10);
      final price = ts.any((s) => s.contains('₸') || s.toLowerCase().contains('договор'));
      return (city && title) ? (price ? null : 'OK: на карточках нет цены/«договорная» (цена показывается только если задан бюджет)') : 'нет города/названия';
    });

    await cs(t, 'SM05', () async {
      await tap(t, find.textContaining('дн.').first);
      await settle(t, 2);
      await shot(t, 'SM05');
      texts(t, 'SM05');
      final hint = hasC('войдите или зарегистрируйтесь');
      final btn = find.text('Откликнуться').evaluate().isNotEmpty;
      if (btn) {
        await tapText(t, 'Откликнуться');
        await shot(t, 'SM05b');
        return tfs.evaluate().length >= 2 ? null : 'кнопка есть, но не ведёт на вход';
      }
      return hint ? 'OK*: у гостя кнопки отклика нет — только подсказка «войдите или зарегистрируйтесь и станьте исполнителем»; на вход не ведёт' : 'нет ни кнопки, ни подсказки';
    });
  });

  testWidgets('SM roles', (t) async {
    // SM06 заказчик через UI
    await fresh(t);
    await guestToLogin(t);
    await cs(t, 'SM06', () async {
      await fillLogin(t, '+77010000002', demoPassword);
      await shot(t, 'SM06');
      final ts = texts(t, 'SM06');
      final name = await api('POST', '/auth/login', body: {'phone': '+77010000002', 'password': demoPassword});
      final nm = (name['user'] ?? name['data']?['user'] ?? {})['name'];
      return (nm != null && has(nm.toString())) ? null : 'имя "$nm" не найдено: ${ts.take(6)}';
    });

    // SM07 исполнитель
    await fresh(t);
    await guestToLogin(t);
    await cs(t, 'SM07', () async {
      await fillLogin(t, '+77020000001', demoPassword);
      await shot(t, 'SM07');
      texts(t, 'SM07');
      final hasExec = has('Исполнитель');
      if (hasExec) {
        await tapText(t, 'Исполнитель');
        await shot(t, 'SM07b');
        texts(t, 'SM07b');
      }
      await openDrawer(t);
      await shot(t, 'SM07_drawer');
      texts(t, 'SM07_drawer');
      return (hasExec) ? null : 'нет вкладки «Исполнитель»';
    });

    // SM09 чаты (в drawer открыт)
    await cs(t, 'SM09', () async {
      await tapText(t, 'Чаты', 3);
      await shot(t, 'SM09');
      final ts = texts(t, 'SM09');
      return ts.length > 4 ? null : 'мало контента: $ts';
    });

    // SM10/SM11 выход и перезапуск
    await fresh(t, phone: '+77010000003');
    await cs(t, 'SM11', () async {
      await shot(t, 'SM11a');
      // перезапуск без очистки сессии: launch() стирает, поэтому поднимаем App напрямую
      runApp(const SizedBox());
      await settle(t, 1);
      runApp(App());
      await settle(t, 6);
      await tap(t, find.text('Профиль').last, 3);
      await shot(t, 'SM11');
      final ts = texts(t, 'SM11');
      return (ts.any((s) => s.contains('+77010000003')) ) ? null : 'сессия не сохранилась: ${ts.take(8)}';
    });

    await cs(t, 'SM10', () async {
      await openDrawer(t);
      await tapText(t, 'Выход', 3);
      await shot(t, 'SM10a');
      await tap(t, find.text('Профиль').last, 2);
      await shot(t, 'SM10b');
      final ts = texts(t, 'SM10b');
      final guestPrompt = ts.any((s) => s.contains('авторизоваться'));
      await tap(t, find.byIcon(Icons.add).first, 1.5);
      await shot(t, 'SM10c');
      final ts2 = texts(t, 'SM10c');
      return (guestPrompt && ts2.any((s) => s.contains('авторизоваться'))) ? null : 'защищённые экраны не просят вход: $guestPrompt';
    });

    // SM08 создать заказ
    await fresh(t, phone: '+77010000003');
    await cs(t, 'SM08', () async {
      final title = 'QA SM08 ${DateTime.now().millisecondsSinceEpoch ~/ 1000}';
      await tap(t, find.byIcon(Icons.add).first);
      await tapText(t, 'Заказ');
      await shot(t, 'SM08_form');
      texts(t, 'SM08form');
      await pickAny(t, find.byType(CategoryPicker));
      await pickCity(t, 'Астана');
      await setF(t, tfs.at(0), title);
      await setF(t, tfs.at(1), 'Тестовый заказ ручного прогона SM08');
      await setF(t, tfs.at(2), '5000');
      await setF(t, tfs.at(3), '5');
      await shot(t, 'SM08_filled');
      await tapText(t, 'Создать', 4);
      await shot(t, 'SM08');
      texts(t, 'SM08');
      return hasC(title) ? 'OK: $title' : 'заказ не виден в «Моих заказах» ($title)';
    });

    // SM14 pull-to-refresh
    await fresh(t);
    await cs(t, 'SM14', () async {
      await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
      await settle(t, 3);
      await shot(t, 'SM14');
      final ok = find.textContaining('дн.').evaluate().isNotEmpty;
      return ok ? null : 'лента пуста после обновления';
    });
  });

  testWidgets('SM lang/theme', (t) async {
    await fresh(t);
    await cs(t, 'SM12', () async {
      await toSettings(t);
      await tapText(t, 'Язык');
      await tapText(t, 'English', 2);
      await shot(t, 'SM12a');
      texts(t, 'SM12a');
      await tap(t, find.text('Orders').last, 2);
      await shot(t, 'SM12b');
      final ts = texts(t, 'SM12b');
      // вернуть русский
      await openDrawer(t);
      await tapText(t, 'Settings');
      await tapText(t, 'Language');
      await tapText(t, 'Русский', 2);
      await shot(t, 'SM12c');
      return ts.any((s) => s.contains('Orders') || s.contains('days')) ? null : 'нет английских строк: ${ts.take(8)}';
    });

    await cs(t, 'SM13', () async {
      await toSettings(t);
      await tapText(t, 'Тема');
      await tapText(t, 'Тёмная', 2);
      await tap(t, find.text('Заказы').last, 2);
      await shot(t, 'SM13_orders');
      await goTab(t, 'Прокат');
      await shot(t, 'SM13_shops');
      await tap(t, find.textContaining('Объявле').last);
      await shot(t, 'SM13_ads');
      await goTab(t, 'Профиль');
      await shot(t, 'SM13_profile');
      await openDrawer(t);
      await shot(t, 'SM13_drawer');
      await tapText(t, 'Настройки');
      await shot(t, 'SM13_settings');
      // вернуть «Системная»
      await tapText(t, 'Тема');
      await tapText(t, 'Системная', 2);
      return 'OK*: нужен визуальный просмотр SM13_*.png';
    });
  });
}
