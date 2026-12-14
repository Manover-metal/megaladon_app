import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mc.dart';

void main() {
  initBinding();
  testWidgets('SM13 dark theme', (t) async {
    await fresh(t, phone: '+77010000001');
    await cs(t, 'SM13', () async {
      await openDrawer(t);
      await tapText(t, 'Настройки');
      await tapText(t, 'Тема');
      await tapText(t, 'Тёмная', 2);
      await tap(t, find.text('Заказы').last, 2);
      await shot(t, 'SM13_orders');
      await tap(t, find.text('Прокат').last, 2);
      await shot(t, 'SM13_shops');
      await tap(t, find.textContaining('Объявле').last, 2);
      await shot(t, 'SM13_ads');
      await tap(t, find.text('Профиль').last, 2.5);
      await shot(t, 'SM13_profile');
      await openDrawer(t);
      await shot(t, 'SM13_drawer');
      await tapText(t, 'Настройки');
      await shot(t, 'SM13_settings');
      await tapText(t, 'Тема');
      await tapText(t, 'Системная', 2);
      return 'OK*: визуальный просмотр SM13_*.png';
    });
  });
}
