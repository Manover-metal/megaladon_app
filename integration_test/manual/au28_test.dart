import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mc.dart';

void main() {
  initBinding();
  testWidgets('AU28 token ttl', (t) async {
    await launch(t, phone: '+77010000004');
    await cs(t, 'AU28', () async {
      await tap(t, find.text('Профиль').last, 2.5);
      final before = has('Сергей');
      mark('AU28start');
      await settle(t, 80); // TTL access = 60 c
      mark('AU28expired');
      // действия, требующие авторизованных запросов
      await tap(t, find.text('Заказы').last, 2);
      await openDrawer(t);
      await tapText(t, 'Мои заказы', 4);
      await shot(t, 'AU28a');
      texts(t, 'AU28a');
      await tap(t, find.text('Профиль').last, 3);
      await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
      await settle(t, 4);
      await shot(t, 'AU28');
      texts(t, 'AU28');
      mark('AU28end');
      final still = has('Сергей') && find.textContaining('авторизоваться').evaluate().isEmpty;
      return (before && still) ? 'OK: сессия жива после TTL (см. refresh в логе)' : 'before=$before still=$still';
    });
  });

  testWidgets('PR18 drawer orders', (t) async {
    await fresh(t, phone: '+77010000001');
    await cs(t, 'PR18_3c', () async {
      await openDrawer(t);
      await tap(t, find.descendant(of: find.byType(Drawer), matching: find.text('Заказы')), 8);
      await shot(t, 'PR18_3c');
      final ts = texts(t, 'PR18_3c');
      return ts.any((s) => s.contains('дн.')) ? null : 'не открылась лента заказов: ${ts.take(5)}';
    });
  });
}
