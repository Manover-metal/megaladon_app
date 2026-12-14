import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
  final title = 'QA-E2E $ts';
  late String cTok;
  int? oid;
  late String xName;

  testWidgets('E2E chain', (t) async {
    cTok = await tok(C);
    final xl = await apiLogin(X, demoPassword);
    xName = (xl['user']['name'] as String);
    final ex0 = await api('GET', '/executor/3', token: xl['token'] as String);
    print('EXEC0: ${ex0['executor'] ?? ex0}');

    await fresh(t, phone: C);
    await cs(t, 'E01', () async {
      await openCreate(t);
      await fillOrder(t, title: title, desc: 'Сквозной заказ', price: '15000', days: '5');
      await submit(t, 'Создать', 5);
      await shot(t, 'E01_c');
      oid = await orderId(cTok, title);
      await calm(t);
      await settle(t, 4);
      await fresh(t, phone: X);
      final ok = await waitFor(t, find.textContaining(title), 20);
      await shot(t, 'E01');
      return ok ? 'OK: id=$oid; на стенде статус 1→2 выставлен вручную (UPDATE orders SET status=2 по title QA-E2E%)' : 'заказ не появился в ленте исполнителя (id=$oid)';
    });

    await cs(t, 'E02', () async {
      await openCard(t, title);
      await tapText(t, 'Предложить услуги', 2.5);
      await setF(t, tfs.at(0), '14000');
      await setF(t, tfs.at(1), '4 дня');
      await pickCity(t, 'Алматы');
      await setF(t, tfs.at(2), 'E2E отклик');
      await submit(t, 'Откликнуться', 5);
      await calm(t);
      await fresh(t, phone: C);
      await toMyOrders(t);
      await openCard(t, title);
      await tap(t, find.textContaining('Предложений').first, 3);
      await shot(t, 'E02');
      final s = texts(t, 'E02').map((e) => e.replaceAll(RegExp(r'\s'), '')).toList();
      return (s.any((e) => e.contains('14000')) && s.any((e) => e.contains('4дня'))) ? null : 'отклика нет в списке: $s';
    });

    await cs(t, 'E03', () async {
      await tapText(t, 'Подробнее', 3);
      await shot(t, 'E03_offer');
      await tapText(t, 'Назначить', 5);
      await shot(t, 'E03_c');
      final cOk = has('В работе');
      final o = await api('GET', '/order/$oid', token: cTok);
      await calm(t);
      await fresh(t, phone: X);
      await toMyOrders(t);
      await tapText(t, 'Как исполнителя', 3);
      await shot(t, 'E03_x');
      final card = find.textContaining(title);
      final xOk = card.evaluate().isNotEmpty && has('В работе');
      return (cOk && xOk) ? null : 'у заказчика В работе=$cOk, у исполнителя=$xOk; api=${(o['order'] ?? o)['status_code']}';
    });

    await cs(t, 'E04', () async {
      // исполнитель -> заказчику
      await openCard(t, title);
      await tapText(t, 'Чат', 4);
      await sendChat(t, 'Привет от исполнителя $ts');
      await shot(t, 'E04_x');
      final a = hasC('Привет от исполнителя');
      await calm(t);
      await fresh(t, phone: C);
      await toMyOrders(t);
      await openCard(t, title);
      await tapText(t, 'Чат', 4);
      await shot(t, 'E04_c');
      final b = hasC('Привет от исполнителя');
      await sendChat(t, 'Ответ заказчика $ts');
      final c = hasC('Ответ заказчика');
      await calm(t);
      await fresh(t, phone: X);
      await toMyOrders(t);
      await tapText(t, 'Как исполнителя', 3);
      await openCard(t, title);
      await tapText(t, 'Чат', 4);
      await shot(t, 'E04_x2');
      final d = hasC('Ответ заказчика');
      return (a && b && c && d) ? null : 'X отправил=$a, C увидел=$b, C ответил=$c, X увидел=$d';
    });
    await calm(t);

    // E05
    final exBefore = await api('GET', '/executor/3', token: cTok);
    print('EXEC_BEFORE: ${exBefore['executor'] ?? exBefore}');
    await fresh(t, phone: C);
    await cs(t, 'E05', () async {
      await toMyOrders(t);
      await openCard(t, title);
      await tapText(t, 'Завершить работу', 2);
      await shot(t, 'E05_dialog');
      await btn(t, 'Завершить работу', 5);
      await shot(t, 'E05');
      final o = await api('GET', '/order/$oid', token: cTok);
      final sc = (o['order'] ?? o)['status_code'];
      return (sc == 4 && hasC('Отзыв по заказу')) ? null : 'status_code=$sc; экран отзыва открыт=${hasC('Отзыв по заказу')}';
    });

    await cs(t, 'E06', () async {
      await tap(t, find.byIcon(Icons.star_rate_rounded).at(4), 0.6);
      await setF(t, tfs.last, 'Отличная работа E2E $ts');
      await shot(t, 'E06_form');
      await tapText(t, 'Оставить отзыв', 5);
      await shot(t, 'E06_done');
      final exAfter = await api('GET', '/executor/3', token: cTok);
      print('EXEC_AFTER: ${exAfter['executor'] ?? exAfter}');
      final rs = await api('GET', '/user/23/ratings', token: cTok);
      print('RATINGS: ${rs.toString().substring(0, rs.toString().length.clamp(0, 600))}');
      final before = ((exBefore['executor'] ?? exBefore)['rating']);
      final after = ((exAfter['executor'] ?? exAfter)['rating']);
      // профиль исполнителя в UI
      await calm(t);
      await fresh(t, phone: C);
      await toMyOrders(t);
      await openCard(t, title);
      await tap(t, find.text(xName).first, 3);
      await shot(t, 'E06');
      final ts2 = texts(t, 'E06');
      final seen = ts2.any((s) => s.contains('Отличная работа E2E'));
      return (seen && '$before' != '$after') ? 'OK: рейтинг $before → $after' : 'отзыв в профиле=$seen, рейтинг $before → $after';
    });

    // E07: повторный отзыв
    await cs(t, 'E07', () async {
      final r = await api('POST', '/order/$oid/rate', token: cTok, body: {'rate': 1, 'comment': 'повтор'});
      final r2 = await api('POST', '/order/$oid/rate', token: cTok, body: {'rate': 1, 'comment': 'повтор 2'});
      print('RATE2: $r $r2');
      await calm(t);
      return (r['_status'] != 200) ? null : 'бэкенд принял повторные отзывы по одному заказу (HTTP ${r['_status']}/${r2['_status']}); в UI кнопки повторного отзыва нет';
    });

    // E08: блокировка из чата
    await fresh(t, phone: C);
    int? chatId;
    await cs(t, 'E08', () async {
      await toXChat(t);
      await tap(t, find.textContaining(xName).first, 3);
      await tapIcon(t, Icons.more_horiz);
      await shot(t, 'E08_menu');
      await tapText(t, 'Заблокировать', 2);
      await shot(t, 'E08_dialog');
      await btn(t, 'Заблокировать', 3);
      await shot(t, 'E08');
      texts(t, 'E08');
      final ch = await api('GET', '/chat', token: cTok);
      for (final c in (ch['list'] ?? ch['chats'] ?? ch['data'] ?? []) as List) {
        final comp = c['companion'];
        if (comp != null && comp['name'] == xName) chatId = int.tryParse('${c['id']}');
      }
      print('CHATS: ${ch.toString().substring(0, 400)} chatId=$chatId');
      final send = await api('POST', '/chat/send-message', token: cTok, body: {'chat_id': '$chatId', 'message': 'после блока'});
      final blocks = await api('GET', '/blocks', token: cTok);
      final inList = blocks.toString().contains(xName);
      await calm(t);
      await calm(t);
      await fresh(t, phone: C);
      await openDrawer(t);
      await tapText(t, 'Настройки', 2.5);
      await tapText(t, 'Заблокированные', 2.5);
      await shot(t, 'E08_blocked');
      final ui = hasC(xName);
      return (send['_status'] == 403 && inList && ui) ? null : 'отправка после блокировки HTTP ${send['_status']}; в списке API=$inList UI=$ui';
    });

    await cs(t, 'E09', () async {
      await tapText(t, 'Разблокировать', 3);
      await shot(t, 'E09_a');
      await calm(t);
      final send = await api('POST', '/chat/send-message', token: cTok, body: {'chat_id': '$chatId', 'message': 'после разблока $ts'});
      await fresh(t, phone: C);
      await toXChat(t);
      await tap(t, find.textContaining(xName).first, 3);
      await sendChat(t, 'Снова на связи $ts');
      await shot(t, 'E09');
      final ok = hasC('Снова на связи');
      return (send['_status'] == 200 && ok) ? null : 'API после разблокировки HTTP ${send['_status']}; сообщение в UI=$ok';
    });
    await calm(t);
  });

  testWidgets('E10 delete executor', (t) async {
    final base = DateTime.now().millisecondsSinceEpoch ~/ 1000 % 90000 + 10000;
    final ph = '+770920$base';
    final t10 = 'QA-E2E-10 $ts';
    final xt = await apiUser(ph, 'Удаляемый Исп');
    final mk = await apiMakeExecutor(xt, 'Удаляемый Исп');
    print('E10 exec: $mk');
    cTok = await tok(C);
    final cr = await api('POST', '/order/create', token: cTok, body: {'title': t10, 'description': 'для E10', 'category_id': 2, 'city_id': 9, 'price_max': 5000, 'execution_days': 3});
    final id = (cr['order'] ?? {})['id'];
    await settle(t, 6); // модерация на стенде (фоновый UPDATE по title QA-E2E%)
    final off = await api('POST', '/order/$id/offer', token: xt, body: {'price': '4000', 'date': '2 дня', 'city_id': 9, 'comment': 'E10 отклик'});
    print('E10 offer: $off');
    await fresh(t, phone: C);
    await toMyOrders(t);
    await openCard(t, t10);
    await tap(t, find.textContaining('Предложений').first, 3);
    await shot(t, 'E10_before');
    final before = hasC('Удаляемый');
    await calm(t);
    // исполнитель удаляет аккаунт через UI
    await fresh(t, phone: ph);
    await tap(t, find.text('Профиль').last, 2.5);
    await tapText(t, 'Удалить аккаунт');
    await setF(t, tfs.last, demoPassword);
    FocusManager.instance.primaryFocus?.unfocus();
    await settle(t, 1);
    await tap(t, find.descendant(of: find.byType(AlertDialog), matching: find.text('Удалить аккаунт')), 10);
    final gone = (await apiLogin(ph, demoPassword))['_status'] != 200;
    await fresh(t, phone: C);
    await cs(t, 'E10', () async {
      await toMyOrders(t);
      await openCard(t, t10);
      await shot(t, 'E10_details');
      await tap(t, find.textContaining('Предложений').first, 3);
      await shot(t, 'E10');
      final ts2 = texts(t, 'E10');
      final red = find.byType(ErrorWidget).evaluate().isNotEmpty;
      final r = await api('GET', '/order/$id/offer', token: cTok);
      print('E10 offers after: $r');
      return (before && gone && !red) ? 'OK: до удаления отклик был ($before), аккаунт удалён ($gone); после — см. скриншот E10, тексты: ${ts2.take(12)}' : 'before=$before gone=$gone crash=$red';
    });
  });
}
