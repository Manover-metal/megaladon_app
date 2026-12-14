// NE — сеть и жизненный цикл. Через прокси (scratchpad proxy.py):
// run.sh ne_test.dart <dev> --dart-define=STAND=http://localhost:18081/api
import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/routing/router.dart';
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

String firstTitle = '';
bool cards() => find.textContaining(firstTitle).evaluate().isNotEmpty;
bool loader() => find.byType(CircularProgressIndicator).evaluate().isNotEmpty;

/// Свернуть в фон (Настройки iOS) и через 6с вернуть приложение — делает хост.
Future<void> bgfg(WidgetTester t) async {
  await ctl('__exec/bgfg');
  await settle(t, 12);
}

void main() {
  initBinding();
  testWidgets('NE2', (t) async {
    await mode('ok');
    final o = await api('GET', '/order?startRow=0&rowsPerPage=15&last=allTime&desc=0&sortBy=status&statuses%5B%5D=2&statuses%5B%5D=3&statuses%5B%5D=4&without_offers=0');
    firstTitle = ((o['list'] as List).first['title'] as String).substring(0, 15);
    print('FIRST $firstTitle');

    await cs(t, 'NE01', () async {
      await mode('down');
      await fresh(t);
      await settle(t, 6);
      final retry = has('Повторить');
      final txt = has('Нет связи с сервером. Проверьте интернет и повторите');
      await mode('ok');
      await tapText(t, 'Повторить', 8);
      final back = await waitFor(t, find.textContaining(firstTitle), 10);
      await shot(t, 'NE01_on');
      return (retry && txt && back) ? 'OK: «Нет связи с сервером…» + «Повторить»; после восстановления «Повторить» загрузил ленту' : 'retry=$retry txt=$txt recovered=$back';
    });

    await cs(t, 'NE06', () async {
      await waitFor(t, find.textContaining(firstTitle), 10);
      await mode('slow');
      await ctl('__reset');
      await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
      var ld = false;
      for (var i = 0; i < 15; i++) {
        await t.pump(const Duration(milliseconds: 100));
        ld = ld || loader() || find.byType(RefreshProgressIndicator).evaluate().isNotEmpty;
      }
      await shot(t, 'NE06_loading');
      await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
      await settle(t, 0.3);
      if (find.byIcon(Icons.refresh).evaluate().isNotEmpty) await tap(t, find.byIcon(Icons.refresh), 0.3);
      await settle(t, 10);
      final n = await cnt('GET /api/order?');
      await mode('ok');
      final ok = cards();
      await shot(t, 'NE06');
      return (ld && ok && n <= 2) ? 'OK: индикатор загрузки виден; pull + pull + иконка обновления за время запроса → GET /api/order: $n' : 'loader=$ld loaded=$ok GET order=$n';
    });

    await cs(t, 'NE07', () async {
      await fresh(t, phone: G);
      final auth = await AuthRepository(localeStorage: SecureLocaleStorageImpl()).read();
      final lo = await api('DELETE', '/auth/logout', token: auth!.token);
      print('LOGOUT ${lo['_status']}');
      root(t).navigate(const InitialRouter(children: [OrderRouter(children: [ListOrdersRoute(), ListMyOrdersRoute()])]));
      final seen = <String>{};
      for (var i = 0; i < 80; i++) {
        await t.pump(const Duration(milliseconds: 100));
        seen.addAll(allTexts(t));
      }
      await shot(t, 'NE07');
      await tapIcon(t, Icons.menu, 1.5);
      await shot(t, 'NE07_drawer');
      final guest = has('Войти') || has('Создать аккаунт');
      print('SEEN ${seen.join(' | ')}');
      final msg = seen.where((s) => RegExp('сесс|Сесс|ойдите|вышли|снова').hasMatch(s)).toList();
      return (guest && msg.isNotEmpty) ? 'OK: гость, сообщение: ${msg.first}' : 'гость=$guest; сообщение о выходе=${msg.isEmpty ? 'нет' : msg}';
    });
  });
}

StackRouter root(WidgetTester t) => find.byType(Scaffold).first.evaluate().first.router.root;
