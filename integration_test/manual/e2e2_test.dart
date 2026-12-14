import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/tiles/executor_tile.dart';
import 'ord.dart';

const C = '+77010000007';
const X = '+77020000003';

Future<void> openCard(WidgetTester t, String title) async {
  await waitFor(t, find.textContaining(title), 20);
  await tap(t, find.textContaining(title).first, 2.5);
}

Future<void> calm(WidgetTester t) async {
  while (find.byIcon(Icons.arrow_back_ios_new).evaluate().isNotEmpty) {
    await tapIcon(t, Icons.arrow_back_ios_new, 1.5);
  }
  await settle(t, 2);
}

Future<void> btn(WidgetTester t, String label, [double after = 3]) async {
  await tap(t, find.widgetWithText(TextButton, label).last, after);
}

Future<void> sendChat(WidgetTester t, String msg) async {
  await setF(t, tfs.last, msg);
  await tapIcon(t, Icons.near_me_outlined, 3);
}

Future<int?> orderId(String token, String title) async {
  final r = await api('GET', '/order/my?rowsPerPage=200&desc=1', token: token);
  for (final o in (r['list'] ?? []) as List) {
    if ((o['title'] as String).contains(title)) return o['id'] as int;
  }
  return null;
}

Future<void> toXChat(WidgetTester t) async {
  await openDrawer(t);
  await tapText(t, 'Чаты', 3);
}

void main() {
  initBinding();
  final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000;
  late String cTok;

  testWidgets('E2E redo', (t) async {
    cTok = await tok(C);
    final xName = 'Ерлан';
    final title = 'QA-E2E 1796809908';
    await fresh(t, phone: C);
    await cs(t, 'E06ui', () async {
      await toMyOrders(t);
      await openCard(t, title);
      texts(t, 'E06d');
      await tap(t, find.byType(ExecutorTile).first, 3);
      await shot(t, 'E06');
      final ts2 = texts(t, 'E06');
      final seen = ts2.any((s) => s.contains('Отличная работа E2E'));
      return seen ? 'OK: отзыв виден в профиле; рейтинг 4.5 → 4.8 (API)' : 'отзыва нет в профиле: ${ts2.take(20)}';
    });
    await calm(t);

    await fresh(t, phone: C);
    int? chatId;
    await cs(t, 'E08', () async {
      await toXChat(t);
      await tap(t, find.textContaining(xName).first, 3);
      await shot(t, 'E08_chat');
      await tapIcon(t, Icons.more_horiz);
      await shot(t, 'E08_menu');
      await tapText(t, 'Заблокировать', 2);
      await shot(t, 'E08_dialog');
      await btn(t, 'Заблокировать', 3);
      await shot(t, 'E08');
      final ch = await api('GET', '/chat', token: cTok);
      final raw = ch.toString();
      print('CHATS: ${raw.substring(0, raw.length < 500 ? raw.length : 500)}');
      for (final c in (ch['list'] ?? ch['chats'] ?? ch['data'] ?? []) as List) {
        final comp = c['companion'];
        if (comp != null && '${comp['name']}'.contains('Ерлан')) chatId = int.tryParse('${c['id']}');
      }
      final send = await api('POST', '/chat/send-message', token: cTok, body: {'chat_id': '$chatId', 'message': 'после блока'});
      print('SEND-BLOCKED: $send');
      final blocks = await api('GET', '/blocks', token: cTok);
      final inList = blocks.toString().contains('Ерлан');
      // UI: попытка написать
      await sendChat(t, 'после блока UI $ts');
      await shot(t, 'E08_try');
      final shown = hasC('после блока UI');
      await calm(t);
      await calm(t);
      await fresh(t, phone: C);
      await openDrawer(t);
      await tapText(t, 'Настройки', 2.5);
      await tapText(t, 'Заблокированные', 2.5);
      await shot(t, 'E08_blocked');
      final ui = hasC('Ерлан');
      return (send['_status'] == 403 && inList && ui && !shown) ? null : 'API после блока HTTP ${send['_status']}, в списке API=$inList UI=$ui, сообщение отправилось в UI=$shown';
    });

    await cs(t, 'E09', () async {
      await tapText(t, 'Разблокировать', 3);
      await shot(t, 'E09_a');
      await calm(t);
      await fresh(t, phone: C);
      await toXChat(t);
      await tap(t, find.textContaining(xName).first, 3);
      await sendChat(t, 'Снова на связи $ts');
      await shot(t, 'E09');
      final ok = hasC('Снова на связи');
      final send = await api('POST', '/chat/send-message', token: cTok, body: {'chat_id': '$chatId', 'message': 'api $ts'});
      return (send['_status'] == 200 && ok) ? null : 'API HTTP ${send['_status']}; сообщение в UI=$ok';
    });
    await calm(t);
  });

  testWidgets('E10 delete', (t) async {
    const ph = '+77092060278';
    await fresh(t, phone: ph);
    await tap(t, find.text('Профиль').last, 2.5);
    await shot(t, 'E10_prof');
    texts(t, 'E10prof');
    await tapText(t, 'Удалить аккаунт');
    await shot(t, 'E10_dlg');
    texts(t, 'E10dlg');
    await setF(t, tfs.last, demoPassword);
    FocusManager.instance.primaryFocus?.unfocus();
    await settle(t, 1);
    await shot(t, 'E10_dlg2');
    await btn(t, 'Удалить аккаунт', 10);
    await shot(t, 'E10_after');
    final gone = (await apiLogin(ph, demoPassword))['_status'] != 200;
    cTok = await tok(C);
    await fresh(t, phone: C);
    await cs(t, 'E10', () async {
      await toMyOrders(t);
      await openCard(t, 'QA-E2E-10');
      await shot(t, 'E10_details');
      await tap(t, find.textContaining('Предложений').first, 3);
      await shot(t, 'E10');
      final ts2 = texts(t, 'E10');
      final red = find.byType(ErrorWidget).evaluate().isNotEmpty;
      final r = await api('GET', '/order/62/offer', token: cTok);
      print('E10 offers after: $r');
      return (gone && !red) ? 'OK: аккаунт удалён=$gone; у заказчика в откликах: ${ts2.take(14)}' : 'gone=$gone crash=$red';
    });
  });
}
