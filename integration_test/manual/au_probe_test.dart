import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/type_picker.dart';
import 'mc.dart';

void main() {
  initBinding();
  testWidgets('probe', (t) async {
    final u = np(newBase(), 8);
    await apiUser(u, 'Тест Пробный');
    await fresh(t, phone: u);
    await openDrawer(t);
    await tapText(t, 'Регистрация металопроката');
    await tap(t, find.byType(TypePicker), 3);
    texts(t, 'P_a');
    await shot(t, 'P_a');
    print('LISTTILES ${find.byType(ListTile).evaluate().length}');
    final r = t.getRect(find.byType(TypePicker));
    print('RECT $r');
    await t.tapAt(r.center);
    await settle(t, 3);
    texts(t, 'P_b');
    await shot(t, 'P_b');
  });
}
