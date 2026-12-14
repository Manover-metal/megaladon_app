import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mk.dart';
void main() {
  initBinding();
  testWidgets('probe', (t) async {
    await fresh(t, phone: '+77020000008');
    await tap(t, find.text('Профиль').last, 2.5);
    await tapText(t, 'Исполнитель', 1.5);
    await tapText(t, 'Изменить исполнителя', 4);
    await shot(t, 'exec');
    texts(t, 'exec');
    await fresh(t, phone: '+77093022965');
    await tap(t, find.text('Профиль').last, 2.5);
    await waitFor(t, find.text('Магазин'), 15);
    await settle(t, 3);
    await tapText(t, 'Магазин', 2);
    await tapText(t, 'Изменить металопрокат', 4);
    await shot(t, 'store2');
    texts(t, 'store2');
  });
}
