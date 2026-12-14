// NE — сеть и жизненный цикл. Через прокси (scratchpad proxy.py):
// run.sh ne_test.dart <dev> --dart-define=STAND=http://localhost:18081/api
import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/fb_notification/push_route.dart';
import 'package:megaladon/core/locale_storage/secure_locale_storage.dart';
import 'package:megaladon/data/repositories/auth/auth_repository.dart';
import 'ord.dart';

const G = '+77091088007';

Future<Map<String, dynamic>> ctl(String p) async {
  final c = HttpClient();
  final r = await c.getUrl(Uri.parse('http://localhost:18081/$p'));
  final s = await (await r.close()).transform(utf8.decoder).join();
  c.close();
  return jsonDecode(s) as Map<String, dynamic>;
}

Future<void> mode(String m) => ctl('__mode/$m');
Future<int> cnt(String sub) async => (await ctl('__count/${Uri.encodeComponent(sub)}'))['n'] as int;

bool cards() => find.textContaining('Кольца из стали').evaluate().isNotEmpty ||
    find.textContaining('Втулки по чертежу').evaluate().isNotEmpty;
bool loader() => find.byType(CircularProgressIndicator).evaluate().isNotEmpty;

/// Свернуть в фон (Настройки iOS) и через 6с вернуть приложение — делает хост.
Future<void> bgfg(WidgetTester t) async {
  await ctl('__exec/bgfg');
  await settle(t, 12);
}

void main() {
  initBinding();
  final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000 % 100000;

  testWidgets('NE', (t) async {
    await mode('ok');
    var r = await apiLogin(G, demoPassword);
    if (r['token'] == null) await apiUser(G, 'QA Сеть Глеб');

    await cs(t, 'NE01', () async {
      await mode('down');
      await fresh(t);
      await settle(t, 8);
      await shot(t, 'NE01');
      final tx = texts(t, 'NE01');
      final retry = has('Повторить');
      final ld = loader();
      await mode('ok');
      if (retry) {
        await tapText(t, 'Повторить', 6);
      } else {
        await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
        await settle(t, 6);
      }
      final back = cards();
      await shot(t, 'NE01_on');
      return (retry && back && !ld) ? 'OK: ошибка + «Повторить», после восстановления лента загрузилась' : 'retry=$retry loaderHangs=$ld recovered=$back; на экране: ${tx.take(8).join(' | ')}';
    });

    await cs(t, 'NE03', () async {
      await mode('500');
      await fresh(t);
      await settle(t, 8);
      await shot(t, 'NE03');
      final tx = texts(t, 'NE03');
      final ld = loader();
      final raw = tx.any((s) => s.contains('Server Error') || s.contains('500') || s.contains('DioException'));
      await mode('ok');
      return (!ld && !raw && !cards()) ? 'OK: лоадер не висит, текст: ${tx.take(6).join(' | ')}' : 'loader=$ld raw=$raw; ${tx.take(10).join(' | ')}';
    });

    await cs(t, 'NE06', () async {
      await mode('slow');
      await ctl('__reset');
      await fresh(t);
      final l1 = loader();
      await shot(t, 'NE06_loading');
      await settle(t, 12);
      final ok = cards();
      // pull-to-refresh дважды подряд в медленной сети
      await ctl('__reset');
      await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
      await settle(t, 0.5);
      await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
      await settle(t, 9);
      await mode('ok');
      final n = await cnt('GET /api/order?');
      final n2 = await cnt('GET /api/order');
      await shot(t, 'NE06');
      return (l1 && ok) ? 'OK: лоадер на старте (6с+3с задержки), лента загрузилась; два pull-to-refresh подряд → GET /api/order*: $n2 (с ?: $n)' : 'loaderAtStart=$l1 loaded=$ok';
    });

    // залогиненный сценарий
    await fresh(t, phone: G);

    await cs(t, 'NE04', () async {
      await toFeed(t);
      await settle(t, 2);
      await t.drag(find.byType(Scrollable).first, const Offset(0, -500));
      await settle(t, 1.5);
      final before = allTexts(t).take(12).join('|');
      await shot(t, 'NE04_before');
      await bgfg(t);
      await shot(t, 'NE04');
      final after = allTexts(t).take(12).join('|');
      final st = await ctl('__count/x'); // проверка что прокси жив
      return before == after ? 'OK: после фона (Настройки iOS 6с) лента в той же позиции ($st)' : 'до: $before\nпосле: $after';
    });

    await cs(t, 'NE05', () async {
      await openCreate(t);
      await fillOrder(t, title: 'QA сеть $ts', desc: 'Описание формы $ts', price: '12345', days: '7');
      await shot(t, 'NE05_before');
      await bgfg(t);
      await shot(t, 'NE05');
      final vals = [0, 1, 2, 3].map((i) => curText(t, i)).toList();
      final ok = vals[0] == 'QA сеть $ts' && vals[1] == 'Описание формы $ts' && vals[2].replaceAll(RegExp(r'\D'), '') == '12345' && vals[3] == '7';
      return ok ? 'OK: поля формы заказа на месте после фона' : 'поля: $vals';
    });

    await cs(t, 'NE02', () async {
      await mode('down');
      await submit(t, 'Создать', 6);
      final tx = texts(t, 'NE02');
      await shot(t, 'NE02');
      final vals = [0, 1, 2, 3].map((i) => curText(t, i)).toList();
      await mode('ok');
      final kept = vals[0] == 'QA сеть $ts' && vals[1] == 'Описание формы $ts';
      final stillForm = has('Создать');
      final created = (await api('GET', '/order/my?rowsPerPage=50&desc=1', token: await tok(G))).toString().contains('QA сеть $ts');
      return (kept && stillForm && !created) ? 'OK: остались на форме, поля сохранены; тексты: ${tx.where((s) => s.length > 12).take(3).join(' | ')}' : 'kept=$kept form=$stillForm created=$created vals=$vals; ${tx.take(10).join(' | ')}';
    });

    // закрыть форму без сохранения
    while (find.byIcon(Icons.arrow_back_ios_new).evaluate().isNotEmpty) {
      await tapIcon(t, Icons.arrow_back_ios_new, 1.5);
      if (has('Выйти') || has('Покинуть')) await tapText(t, has('Выйти') ? 'Выйти' : 'Покинуть', 1.5);
    }

    await cs(t, 'NE08', () async {
      final route = routeForPushData({'order_id': '2', 'type': 'new_offer'});
      final ctx = find.byType(Scaffold).first.evaluate().first;
      ctx.router.root.navigate(route!);
      await settle(t, 5);
      await shot(t, 'NE08');
      final ok = await waitFor(t, find.textContaining('Втулки по чертежу'), 8);
      return ok ? 'OK:EMU: payload {order_id:"2"} → тот же путь, что PushOpenListener._open → открыты детали заказа №2' : 'детали заказа не открылись';
    });

    await cs(t, 'NE09', () async {
      final before = allTexts(t).take(8).join('|');
      final payloads = [
        {'type': 'mystery'},
        {'order_id': 'abc'},
        {'order_id': 0},
        {'order_id': -5},
        <String, dynamic>{},
      ];
      final routes = payloads.map(routeForPushData).toList();
      await settle(t, 2);
      final after = allTexts(t).take(8).join('|');
      return (routes.every((r) => r == null) && before == after) ? 'OK:EMU: мусорные payload → null, навигации нет, падений нет' : 'routes=$routes';
    });

    await cs(t, 'NE07', () async {
      await tapIcon(t, Icons.arrow_back_ios_new, 2);
      final auth = await AuthRepository(localeStorage: SecureLocaleStorageImpl()).read();
      final lo = await api('DELETE', '/auth/logout', token: auth!.token);
      print('LOGOUT ${lo['_status']}');
      await openDrawer(t);
      await tapText(t, 'Мои заказы', 0.2);
      final seen = <String>{};
      for (var i = 0; i < 60; i++) {
        await t.pump(const Duration(milliseconds: 100));
        seen.addAll(allTexts(t));
      }
      await shot(t, 'NE07');
      await openDrawer(t);
      await shot(t, 'NE07_drawer');
      final guest = has('Войти') || has('Создать аккаунт');
      final msg = seen.where((s) => s.contains('сесс') || s.contains('Сесс') || s.contains('войдите') || s.contains('Войдите') || s.contains('вышли')).toList();
      return (guest && msg.isNotEmpty) ? 'OK: гость, сообщение: ${msg.first}' : 'гость=$guest; сообщение о выходе=${msg.isEmpty ? 'нет' : msg}';
    });
  });
}
