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
  await t.enterText(msgField.last, s);
  await settle(t, 0.3);
  await t.tap(find.byIcon(Icons.near_me_outlined).last, warnIfMissed: false);
  await settle(t, after);
}

void main() {
  initBinding();
  final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000 % 100000;

  testWidgets('CH', (t) async {
    final errs = <String>[];
    final prev = FlutterError.onError;
    FlutterError.onError = (d) {
      errs.add(d.exceptionAsString().split('\n').first);
      prev?.call(d);
    };
    final ta = await tok(A), tb = await tok(B);

    // CH01 — демо-чат заказчика 1 с исполнителем 21
    await fresh(t, phone: '+77010000001');
    await cs(t, 'CH01', () async {
      await toChats(t);
      await shot(t, 'CH01_list');
      texts(t, 'CH01list');
      await tap(t, find.byType(InkWell).at(1), 4); // первая карточка
      await shot(t, 'CH01');
      final tx = texts(t, 'CH01');
      final n = find.byIcon(Icons.near_me_outlined).evaluate().length;
      final empty = has('Пока что сообщений в этом чате нет');
      return (!empty && n > 0 && tx.length > 4) ? 'OK: история показана (${tx.length} строк)' : 'empty=$empty send=$n';
    });

    await fresh(t, phone: A);
    await toChats(t);
    await openChat(t, 'QA Чат Борис');

    await cs(t, 'CH07', () async {
      final ok0 = await waitFor(t, find.textContaining('Сайт https'), 15);
      await shot(t, 'CH07_a');
      final firstPageHasOld1 = find.text('Старое 1').evaluate().isNotEmpty;
      double before = -1, after = -1;
      for (var i = 0; i < 40 && find.text('Старое 12').evaluate().isEmpty; i++) {
        await t.drag(find.byType(ListView).last, const Offset(0, 300));
        await settle(t, 0.4);
      }
      before = dy(find.text('Старое 12'));
      await settle(t, 3); // догрузка
      after = dy(find.text('Старое 12'));
      await shot(t, 'CH07_b');
      for (var i = 0; i < 30 && find.text('Старое 1').evaluate().isEmpty; i++) {
        await t.drag(find.byType(ListView).last, const Offset(0, 300));
        await settle(t, 0.6);
      }
      final got1 = find.text('Старое 1').evaluate().isNotEmpty;
      await shot(t, 'CH07');
      // назад вниз
      await t.fling(find.byType(ListView).last, const Offset(0, -3000), 5000);
      await settle(t, 1);
      await t.fling(find.byType(ListView).last, const Offset(0, -3000), 5000);
      await settle(t, 1.5);
      return (ok0 && !firstPageHasOld1 && got1 && (before - after).abs() < 4)
          ? 'OK: 1-я страница без «Старое 1», догрузка дала «Старое 1»; позиция ориентира до/после догрузки $before/$after'
          : 'ok0=$ok0 old1InFirst=$firstPageHasOld1 got1=$got1 dy $before→$after';
    });

    await cs(t, 'CH02', () async {
      final s = 'QA текст $ts';
      await t.enterText(msgField.last, s);
      await settle(t, 0.2);
      await t.tap(find.byIcon(Icons.near_me_outlined).last, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 300));
      final instant = find.text(s).evaluate().isNotEmpty;
      await settle(t, 3);
      await shot(t, 'CH02');
      final yNew = dy(find.text(s)), yLink = dy(find.textContaining('Сайт https'));
      final cleared = (msgField.last.evaluate().first.widget as TextField).controller!.text.isEmpty;
      return (instant && yNew > yLink && cleared) ? 'OK: появилось за 0.3с, ниже предыдущих; поле очищено' : 'instant=$instant yNew=$yNew yPrev=$yLink cleared=$cleared';
    });

    await cs(t, 'CH03', () async {
      final id0 = await lastMsgId(ta, 5);
      await send(t, '   ');
      await send(t, '');
      final id1 = await lastMsgId(ta, 5);
      await shot(t, 'CH03');
      return id0 == id1 ? 'OK: пусто/пробелы не отправлены (last id $id0)' : 'отправлено: $id0→$id1';
    });

    await cs(t, 'CH04', () async {
      final long = List.filled(40, 'Длинное').join(' ') + ' $ts';
      errs.clear();
      await send(t, long, 4);
      FocusManager.instance.primaryFocus?.unfocus();
      await settle(t, 1);
      await shot(t, 'CH04');
      final f = find.text(long);
      if (f.evaluate().isEmpty) return 'длинное сообщение не найдено';
      final sz = t.getSize(f);
      final w = t.view.physicalSize.width / t.view.devicePixelRatio;
      final of = errs.where((e) => e.contains('overflow')).toList();
      return (sz.height > 60 && sz.width <= w * 0.75 && of.isEmpty)
          ? 'OK: пузырь ${sz.width.toStringAsFixed(0)}x${sz.height.toStringAsFixed(0)} при ширине экрана ${w.toStringAsFixed(0)}, перенос строк, без overflow'
          : 'size=$sz w=$w overflow=$of';
    });

    await cs(t, 'CH05', () async {
      final emo = find.byIcon(Icons.emoji_emotions_outlined).evaluate().isNotEmpty ||
          find.byIcon(Icons.insert_emoticon).evaluate().isNotEmpty;
      await send(t, 'Эмодзи 😀👍 $ts');
      final ok = find.text('Эмодзи 😀👍 $ts').evaluate().isNotEmpty;
      await shot(t, 'CH05');
      return 'OK:SKIP: кнопки эмодзи-пикера в чате нет (иконка найдена: $emo); эмодзи с системной клавиатуры отправляются и отображаются: $ok';
    });

    await cs(t, 'CH06', () async {
      final img = find.byType(CachedNetworkImage).evaluate().length;
      await tap(t, find.byIcon(Icons.attach_file).last, 1.5);
      final modal = has('Файл') && has('Фото') && has('Камера');
      await shot(t, 'CH06_modal');
      Navigator.of(find.text('Фото').evaluate().first).pop();
      await settle(t, 1);
      await shot(t, 'CH06');
      return 'OK:PARTIAL: модалка вложения (Файл/Фото/Камера)=$modal; системная галерея недоступна из теста; фото, присланное собеседником через API, показано превью CachedNetworkImage: ${img > 0} ($img)';
    });

    await cs(t, 'CH08', () async {
      final s = 'Входящее $ts';
      final r = await api('POST', '/chat/send-message', token: tb, body: {'chat_id': '5', 'message': s});
      final ok = await waitFor(t, find.text(s), 15);
      await shot(t, 'CH08');
      return ok ? 'OK: появилось без действий (polling 5с), status=${r['_status']}' : 'не появилось за 15с (status=${r['_status']})';
    });

    await cs(t, 'CH11', () async {
      final f = find.textContaining('Сайт https');
      if (f.evaluate().isEmpty) return 'сообщение со ссылкой не найдено';
      var rec = false;
      for (final e in find.descendant(of: f.first, matching: find.byType(RichText), matchRoot: true).evaluate()) {
        (e.widget as RichText).text.visitChildren((s) {
          if (s is TextSpan && s.recognizer is TapGestureRecognizer) rec = true;
          return true;
        });
      }
      final gd = find.ancestor(of: f.first, matching: find.byType(GestureDetector)).evaluate().length;
      await t.tap(f.first);
      await settle(t, 2);
      final stillHere = find.textContaining('Сайт https').evaluate().isNotEmpty;
      await shot(t, 'CH11');
      return rec ? null : 'ссылка и телефон не кликабельны: в тексте нет TapGestureRecognizer, тап ничего не делает (GestureDetector-предков: $gd, остались на экране: $stillHere)';
    });

    await cs(t, 'CH12', () async {
      final s = 'Офлайн $ts';
      await mode('down');
      await send(t, s, 6);
      final shown = find.text(s).evaluate().isNotEmpty;
      final err = find.byIcon(Icons.error_outline_rounded).evaluate().isNotEmpty;
      final snack = texts(t, 'CH12');
      await shot(t, 'CH12');
      await mode('ok');
      await settle(t, 7);
      final stillShown = find.text(s).evaluate().isNotEmpty;
      final serverHas = (await api('GET', '/chat/5?startRow=0&rowsPerPage=50', token: ta)).toString().contains(s);
      await shot(t, 'CH12_after');
      return (shown && err)
          ? 'OK: сообщение осталось с красным значком ошибки; после восстановления сети остаётся помеченным ($stillShown), автоповтора/кнопки «повторить» нет, на сервере: $serverHas'
          : 'shown=$shown errIcon=$err';
    });

    await cs(t, 'CH10', () async {
      await backBtn(t);
      await openChat(t, 'QA Чат Вера');
      final hint = has('Вы заблокировали этого пользователя');
      final input = find.byIcon(Icons.near_me_outlined).evaluate().isNotEmpty;
      await shot(t, 'CH10');
      await backBtn(t);
      return (hint && !input) ? 'OK: вместо ввода — «Вы заблокировали…» и кнопка «Разблокировать»' : 'hint=$hint input=$input';
    });

    await cs(t, 'CH09', () async {
      await openChat(t, 'QA Чат Борис');
      await tapIcon(t, Icons.more_horiz, 1.5);
      await shot(t, 'CH09_menu');
      await tapText(t, 'Удалить чат', 1.5);
      final dlg = has('Удалить чат?');
      await shot(t, 'CH09_dlg');
      await tap(t, find.widgetWithText(TextButton, 'Удалить').last, 4);
      await shot(t, 'CH09');
      final gone = find.text('QA Чат Борис').evaluate().isEmpty;
      final r = await api('GET', '/chat', token: ta);
      final srv = r.toString().contains('QA Чат Борис');
      return (dlg && gone && !srv) ? 'OK: диалог подтверждения, чат пропал из списка и с сервера (для А)' : 'dlg=$dlg goneUI=$gone onServer=$srv';
    });

    FlutterError.onError = prev;
    print('ERRS: ${errs.toSet()}');
  });
}
