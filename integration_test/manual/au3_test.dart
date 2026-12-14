import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/type_picker.dart';
import 'mc.dart';

void main() {
  initBinding();
  final base = newBase();
  final u3 = np(base, 5);

  testWidgets('AU3 executor + shop', (t) async {
    print('PHONES u3=$u3');
    await apiUser(u3, 'Тест Ддд');
    await fresh(t, phone: u3);

    await cs(t, 'AU22', () async {
      await openDrawer(t);
      await tapText(t, 'Регистрация металопроката');
      await shot(t, 'AU22_form');
      texts(t, 'SHOPFORM');
      await setF(t, tfs.at(0), 'ТОО Тест');
      await setF(t, tfs.at(2), 'ул. Магазинная 2');
      await pickAny(t, find.byType(TypePicker));
      await pickCity(t, 'Астана');
      await tapText(t, 'Добавить Контакт', 1.5);
      await shot(t, 'AU22_contact');
      texts(t, 'CONTACT');
      final n = tfs.evaluate().length;
      print('TFCOUNT $n');
      await setF(t, tfs.at(n - 2), '+77001234567');
      await setF(t, tfs.at(n - 1), 'Иван');
      await submit(t, 'Зарегистрироваться', 6);
      await shot(t, 'AU22');
      final ts = texts(t, 'AU22');
      return ts.any((s) => s.startsWith('БИН/ИИН') && s.contains('не')) ? null : 'нет ошибки БИН';
    });

    await cs(t, 'AU21', () async {
      await setF(t, tfs.at(1), '123456789012');
      await submit(t, 'Зарегистрироваться', 9);
      await shot(t, 'AU21');
      texts(t, 'AU21');
      final r = await apiLogin(u3, demoPassword);
      final st = (r['user'] ?? {})['store'];
      return st != null ? null : 'магазин не создан';
    });
  });
}
