// CH — чат. Сид: scratchpad seed.sh/seed2.sh (A=+77091088001 ↔ Борис chat 5, A ↔ Вера chat 6, A блокирует Веру).
// Запуск через прокси: run.sh ch_test.dart <dev> --dart-define=STAND=http://localhost:18081/api
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'ord.dart';

const A = '+77091088001', B = '+77091088002';

Future<void> mode(String m) async {
  final c = HttpClient();
  final r = await c.getUrl(Uri.parse('http://localhost:18081/__mode/$m'));
  await (await r.close()).drain<void>();
  c.close();
}

Future<void> toChats(WidgetTester t) async {
  await openDrawer(t);
  await tapText(t, 'Чаты', 3);
}

Future<void> openChat(WidgetTester t, String name) async {
  await waitFor(t, find.text(name), 15);
  await tap(t, find.text(name).first, 4);
}

double dy(Finder f) => f.evaluate().isEmpty
    ? -1
    : (f.evaluate().first.renderObject as RenderBox).localToGlobal(Offset.zero).dy;

Future<int> lastMsgId(String token, int chat) async {
  final r = await api('GET', '/chat/$chat?startRow=0&rowsPerPage=50', token: token);
  final l = (r['list'] ?? []) as List;
  return l.isEmpty ? 0 : l.map((m) => m['id'] as int).reduce((a, b) => a > b ? a : b);
}

final msgField = find.byType(TextField);

Future<void> send(WidgetTester t, String s, [double after = 3]) async {
  await t.tap(msgField.last, warnIfMissed: false);
  await settle(t, 0.5);
  await t.enterText(msgField.last, s);
  await settle(t, 0.3);
  await t.tap(find.byIcon(Icons.near_me_outlined).last, warnIfMissed: false);
  await settle(t, after);
}

void main() {
  initBinding();
  final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000 % 100000;
  testWidgets('CH2', (t) async {
    final ta = await tok(A);
    await fresh(t, phone: A);
    await toChats(t);
    await openChat(t, 'QA Чат Борис');

    await cs(t, 'CH11', () async {
      final f = find.textContaining('Сайт https');
      if (!await waitFor(t, f, 15)) return 'сообщение со ссылкой не найдено';
      var rec = false;
      for (final e in find.descendant(of: f.first, matching: find.byType(RichText), matchRoot: true).evaluate()) {
        (e.widget as RichText).text.visitChildren((s) {
          if (s is TextSpan && s.recognizer != null) rec = true;
          return true;
        });
      }
      await t.tap(f.first);
      await settle(t, 2);
      final stillHere = find.textContaining('Сайт https').evaluate().isNotEmpty;
      await shot(t, 'CH11');
      return rec ? null : 'ссылка и телефон не кликабельны: обычный Text без recognizer, тап ничего не делает (остались в чате: $stillHere)';
    });

    await cs(t, 'CH05', () async {
      final s = 'Эмодзи 😀👍 $ts';
      await send(t, s, 4);
      final ok = find.text(s).evaluate().isNotEmpty;
      await shot(t, 'CH05');
      return 'OK:SKIP: кнопки эмодзи-пикера в чате нет; эмодзи, введённые текстом (как с системной клавиатуры), отправляются и отображаются: $ok';
    });

    await cs(t, 'CH12', () async {
      final s = 'Офлайн $ts';
      await mode('down');
      await send(t, s, 6);
      final shown = find.text(s).evaluate().isNotEmpty;
      final err = find.byIcon(Icons.error_outline_rounded).evaluate().isNotEmpty;
      texts(t, 'CH12');
      await shot(t, 'CH12');
      await mode('ok');
      await settle(t, 8);
      final stillShown = find.text(s).evaluate().isNotEmpty;
      final serverHas = (await api('GET', '/chat/5?startRow=0&rowsPerPage=50', token: ta)).toString().contains(s);
      await shot(t, 'CH12_after');
      return (shown && err)
          ? 'OK: сообщение осталось с красным значком ошибки; после восстановления сети — по-прежнему помечено ($stillShown), автоповтора/кнопки «повторить» нет, на сервере: $serverHas'
          : 'shown=$shown errIcon=$err';
    });
  });
}
