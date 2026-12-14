// Регресс исправлений раунда 4: SP07 (гость → вход), NE07 (сессия отозвана).
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/locale_storage/secure_locale_storage.dart';
import 'package:megaladon/data/repositories/auth/auth_repository.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'ord.dart';

Future<void> row(WidgetTester t, String title, [double after = 3]) async {
  final f = find.ancestor(of: find.text(title), matching: find.byType(InkWell));
  await t.ensureVisible(find.text(title).first);
  await settle(t, 0.5);
  (f.first.evaluate().first.widget as InkWell).onTap!();
  await settle(t, after);
}

StackRouter root(WidgetTester t) =>
    find.byType(Scaffold).first.evaluate().first.router.root;

void main() {
  initBinding();
  testWidgets('regr', (t) async {
    await fresh(t);
    await cs(t, 'SP07', () async {
      await openDrawer(t);
      await tapText(t, 'Настройки', 2);
      await row(t, 'Сообщить о проблеме', 3);
      await shot(t, 'SP07');
      final login = has('Войти') && find.byType(TextField).evaluate().length >= 2;
      return login ? null : 'экран входа не открыт: ${texts(t).take(8).join(' | ')}';
    });

    await fresh(t, phone: '+77091088007');
    await cs(t, 'NE07', () async {
      final auth =
          await AuthRepository(localeStorage: SecureLocaleStorageImpl()).read();
      await api('DELETE', '/auth/logout', token: auth!.token);
      root(t).navigate(const InitialRouter(children: [
        OrderRouter(children: [ListOrdersRoute(), ListMyOrdersRoute()])
      ]));
      final seen = <String>{};
      for (var i = 0; i < 60; i++) {
        await t.pump(const Duration(milliseconds: 100));
        seen.addAll(allTexts(t));
      }
      await settle(t, 2);
      await shot(t, 'NE07');
      final msg = seen.any((s) => s.contains('Сессия истекла'));
      final myOrders = find.byType(TabBar).evaluate().isNotEmpty &&
          has('Как пользователя');
      return msg && !myOrders
          ? null
          : 'сообщение=$msg, остался на «Мои заказы»=$myOrders';
    });
  });
}
