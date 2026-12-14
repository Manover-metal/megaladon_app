// SP — поддержка и безопасность. Сид: seed.sh (D=+77091088004, чат D↔E id 7, D блокирует Фёдора).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'ord.dart';

const D = '+77091088004';

Future<void> toSettings(WidgetTester t) async {
  await openDrawer(t);
  await tapText(t, 'Настройки', 2);
}

/// Строка настроек: вызываем onTap напрямую (строки внизу уходят под меню).
Future<void> row(WidgetTester t, String title, [double after = 3]) async {
  final f = find.ancestor(of: find.text(title), matching: find.byType(InkWell));
  await t.ensureVisible(find.text(title).first);
  await settle(t, 0.5);
  (f.first.evaluate().first.widget as InkWell).onTap!();
  await settle(t, after);
}

Future<int> tickets(String token) async {
  final r = await api('GET', '/support/tickets', token: token);
  final l = r['list'] ?? r['tickets'] ?? r['data'];
  return l is List ? l.length : -1;
}

void main() {
  initBinding();
  testWidgets('SP2', (t) async {
    final td = await tok(D);
    const blockedHint = 'см. SP04_block.png';
    await fresh(t, phone: D);
    await cs(t, 'SP04', () async {
      await toSettings(t);
      await row(t, 'Заблокированные', 3);
      await waitFor(t, find.text('QA Нарушитель Егор'), 10);
      await shot(t, 'SP04');
      final e = has('QA Нарушитель Егор'), f = has('QA Блок Фёдор');
      return (e && f) ? 'OK: оба заблокированных в списке (Егор — из меню чата, в чате сразу подсказка: $blockedHint)' : 'Егор=$e Фёдор=$f';
    });

    await cs(t, 'SP05', () async {
      final b = find.ancestor(of: find.text('QA Нарушитель Егор'), matching: find.byType(Row));
      final btn = find.descendant(of: b.first, matching: find.widgetWithText(TextButton, 'Разблокировать'));
      await tap(t, btn.first, 3);
      await shot(t, 'SP05');
      final gone = !has('QA Нарушитель Егор');
      final r = await api('GET', '/blocks', token: td);
      final srv = r.toString().contains('QA Нарушитель Егор');
      return (gone && !srv && has('QA Блок Фёдор')) ? 'OK: Егор пропал из списка и с сервера, Фёдор остался' : 'goneUI=$gone onServer=$srv';
    });
  });
}
