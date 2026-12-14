import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mc.dart';

void main() {
  initBinding();
  testWidgets('restore theme', (t) async {
    await fresh(t);
    await openDrawer(t);
    await tapText(t, 'Настройки');
    await tapText(t, 'Тема');
    await tapText(t, 'Тёмная', 2);
    await shot(t, 'RESTORE');
    texts(t, 'RESTORE');
  });
}
