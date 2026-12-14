// Регресс исправлений «все баги»: B2, B4, магазин→объявления, «Забыли пароль».
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mk.dart';
import 'ord.dart';

void main() {
  initBinding();
  testWidgets('regr2', (t) async {
    await fresh(t);
    await cs(t, 'STORE_ADS', () async {
      await toStores(t);
      await tap(t, find.textContaining('QA-ST Альфа Астана'), 3);
      final b = find.text('Объявления магазина');
      if (b.evaluate().isEmpty) return 'кнопки нет';
      await t.ensureVisible(b);
      await settle(t, 0.5);
      (t.widget<OutlinedButton>(find.ancestor(of: b, matching: find.byType(OutlinedButton)).first)).onPressed!();
      await settle(t, 4);
      await shot(t, 'STORE_ADS');
      return seen(t, 'QA-AD') ? null : 'объявлений магазина не видно: ${texts(t).take(10).join(' | ')}';
    });

    await fresh(t);
    await cs(t, 'FORGOT', () async {
      await guestToLogin(t);
      await tapText(t, 'Забыли пароль?', 2);
      await shot(t, 'FORGOT_1');
      final styled = seen(t, 'пришлём SMS с кодом');
      await setF(t, find.byType(TextField).first, '+77009999999');
      await tapText(t, 'Отправить код', 3);
      await shot(t, 'FORGOT_2');
      final reset = seen(t, 'Код отправлен на');
      final resend = seen(t, 'Выслать код повторно через');
      return styled && reset && resend ? null : 'стиль=$styled, экран сброса=$reset, повтор=$resend';
    });

    await fresh(t, phone: '+77091088008');
    await cs(t, 'B4', () async {
      await toMyOrders(t);
      await settle(t, 3);
      await shot(t, 'B4');
      return find.textContaining('У вас пока нет заказов', findRichText: true).evaluate().isNotEmpty ? null : 'нет подсказки: ${texts(t).take(10).join(' | ')}';
    });

    await cs(t, 'B2', () async {
      await openCreate(t);
      await setF(t, find.byType(TextField).first, 'Черновик');
      await backBtn(t);
      await settle(t, 1);
      await shot(t, 'B2_dialog');
      final dialog = has('Выйти без сохранения?');
      if (!dialog) return 'диалога нет';
      await tapText(t, 'Отмена', 1);
      final stayed = has('Черновик');
      await backBtn(t);
      await tapText(t, 'Выйти', 2);
      final left = !has('Черновик');
      return stayed && left ? null : 'остался после отмены=$stayed, ушёл после «Выйти»=$left';
    });
  });
}
