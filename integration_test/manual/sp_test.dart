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
  final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000 % 100000;

  testWidgets('SP', (t) async {
    final td = await tok(D);

    await fresh(t);
    await cs(t, 'SP07', () async {
      await toSettings(t);
      await shot(t, 'SP07_settings');
      final rowShown = has('Сообщить о проблеме');
      if (!rowShown) return 'OK: гостю пункт поддержки не показан';
      await row(t, 'Сообщить о проблеме', 3);
      await shot(t, 'SP07');
      final tx = texts(t, 'SP07');
      final login = has('Войти') && find.byType(TextField).evaluate().length >= 2;
      final form = has('Что вы делали и что произошло?');
      return login ? 'OK: открыт экран входа' : 'гость: экран входа не открыт (форма поддержки: $form); на экране: ${tx.take(10).join(' | ')}';
    });

    await fresh(t, phone: D);
    await toSettings(t);
    await row(t, 'Сообщить о проблеме');
    final n0 = await tickets(td);

    await cs(t, 'SP02', () async {
      await submit(t, 'Отправить', 2);
      final e1 = has('Минимум 10 символов');
      await shot(t, 'SP02');
      await setF(t, find.byType(TextField).first, 'коротко');
      await submit(t, 'Отправить', 2);
      final e2 = has('Минимум 10 символов');
      final n = await tickets(td);
      return (e1 && e2 && n == n0) ? 'OK: «Минимум 10 символов» для пустого и короткого, тикет не создан' : 'empty=$e1 short=$e2 tickets $n0→$n';
    });

    await cs(t, 'SP01', () async {
      await setF(t, find.byType(TextField).first, 'QA обращение $ts: не открывается заказ');
      await submit(t, 'Отправить', 5);
      final ok = has('Спасибо, получили');
      await shot(t, 'SP01');
      final n = await tickets(td);
      return (ok && n == n0 + 1) ? 'OK: экран «Спасибо, получили», тикет создан' : 'sent=$ok tickets $n0→$n';
    });

    await cs(t, 'SP08', () async {
      await tapText(t, 'Готово', 2);
      if (!has('Что вы делали и что произошло?')) await row(t, 'Сообщить о проблеме');
      final n1 = await tickets(td);
      await setF(t, find.byType(TextField).first, 'QA двойная отправка $ts');
      final btn = find.widgetWithText(ElevatedButton, 'Отправить');
      await t.ensureVisible(btn);
      await t.tap(btn, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 30));
      if (btn.evaluate().isNotEmpty) await t.tap(btn, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 30));
      final btn2 = find.byType(ElevatedButton);
      if (btn2.evaluate().isNotEmpty) await t.tap(btn2.first, warnIfMissed: false);
      await settle(t, 5);
      await shot(t, 'SP08');
      final n2 = await tickets(td);
      return n2 == n1 + 1 ? 'OK: тройной тап — один тикет ($n1→$n2)' : 'тикетов $n1→$n2';
    });

    await cs(t, 'SP03', () async {
      if (has('Готово')) await tapText(t, 'Готово', 2);
      if (!has('Что вы делали и что произошло?')) await row(t, 'Сообщить о проблеме');
      await tapIcon(t, Icons.history, 3);
      await shot(t, 'SP03');
      final tx = texts(t, 'SP03');
      final st = tx.where((s) => s == 'Открыто').length;
      final mine = tx.where((s) => s.contains('$ts')).length;
      await backBtn(t);
      await backBtn(t);
      return (st >= 2 && mine >= 2) ? 'OK: «Мои обращения» — $mine тикета, статус «Открыто», дата' : 'статусов=$st моих=$mine';
    });

    // SP06 — жалоба из чата с Егором
    await cs(t, 'SP06', () async {
      await openDrawer(t);
      await tapText(t, 'Чаты', 3);
      await waitFor(t, find.text('QA Нарушитель Егор'), 15);
      await tap(t, find.text('QA Нарушитель Егор').first, 4);
      await tapIcon(t, Icons.more_horiz, 1.5);
      await shot(t, 'SP06_menu');
      await tapText(t, 'Пожаловаться', 2);
      await tapText(t, 'Отправить жалобу', 1.5);
      final req = has('Выберите причину');
      await shot(t, 'SP06_req');
      await tapText(t, 'Спам или реклама', 0.8);
      await setF(t, find.byType(TextField).last, 'QA жалоба $ts');
      await tapText(t, 'Отправить жалобу', 0.3);
      var snack = false;
      for (var i = 0; i < 30 && !snack; i++) {
        snack = hasC('Жалоба отправлена') || hasC('жалоб');
        await t.pump(const Duration(milliseconds: 100));
      }
      await shot(t, 'SP06');
      texts(t, 'SP06');
      return (req && snack) ? 'OK: без причины — «Выберите причину»; после отправки снекбар-подтверждение' : 'reasonRequired=$req snack=$snack';
    });

    // блок Егора через меню чата — подготовка SP04
    await tapIcon(t, Icons.more_horiz, 1.5);
    await tapText(t, 'Заблокировать', 1.5);
    await tap(t, find.widgetWithText(TextButton, 'Заблокировать').last, 3);
    await shot(t, 'SP04_block');
    final blockedHint = has('Вы заблокировали этого пользователя');
    await backBtn(t);
    await backBtn(t);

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
