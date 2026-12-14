import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/type_picker.dart';
import 'mc.dart';

void main() {
  initBinding();
  final base = newBase();
  final u1 = np(base, 0), u2 = np(base, 1);

  testWidgets('AU2 login flows', (t) async {
    // ignore: avoid_print
    print('PHONES u1=$u1 u2=$u2');
    await apiRegister(u1, 'Тест Вввв');
    await apiRegister(u2, 'Тест Гггг');

    await fresh(t);
    await guestToLogin(t);
    await cs(t, 'AU07', () async {
      await setF(t, tfs.at(0), u1);
      await setF(t, tfs.at(1), demoPassword);
      mark('AU07start');
      final b = find.text('Войти').first;
      await t.tap(b, warnIfMissed: false);
      await t.tap(b, warnIfMissed: false);
      await settle(t, 5);
      mark('AU07end');
      await shot(t, 'AU07');
      texts(t, 'AU07');
      return has('Тест Вввв') ? 'OK: вошли, число запросов смотреть по MARK в логе' : 'не вошли';
    });

    await cs(t, 'AU27', () async {
      final popped = await WidgetsBinding.instance.handlePopRoute();
      await settle(t, 1.5);
      await shot(t, 'AU27');
      texts(t, 'AU27');
      final onLogin = has('Авторизация') && tfs.evaluate().length >= 2;
      return onLogin ? 'экран входа открыт (pop=$popped)' : null;
    });

    // AU26: гость → «+» → создать заказ
    await fresh(t);
    await cs(t, 'AU26', () async {
      await tap(t, find.byIcon(Icons.add).first);
      await shot(t, 'AU26a');
      await tapText(t, 'Продолжить');
      await shot(t, 'AU26b');
      await setF(t, tfs.at(0), u1);
      await setF(t, tfs.at(1), demoPassword);
      await tapText(t, 'Войти', 5);
      await shot(t, 'AU26c');
      texts(t, 'AU26c');
      return null;
    });

    // AU23-25 сброс пароля
    await fresh(t);
    await guestToLogin(t);
    await tapText(t, 'Забыли пароль?');
    await cs(t, 'AU24', () async {
      await setF(t, tfs.at(0), '+77099999998');
      await tapText(t, 'Отправить код', 3);
      await shot(t, 'AU24');
      texts(t, 'AU24');
      return null;
    });
    await cs(t, 'AU25', () async {
      await setF(t, tfs.at(0), u2);
      await tapText(t, 'Отправить код', 3);
      await shot(t, 'AU25a');
      texts(t, 'AU25a');
      await setF(t, tfs.at(0), smsCode);
      await setF(t, tfs.at(1), 'newpass123');
      await setF(t, tfs.at(2), 'newpass999');
      await tapText(t, 'Сменить пароль', 2);
      await shot(t, 'AU25');
      texts(t, 'AU25');
      return hasC('Пароли не совпадают') ? null : 'нет ошибки несовпадения';
    });
    await cs(t, 'AU23', () async {
      await setF(t, tfs.at(2), 'newpass123');
      await tapText(t, 'Сменить пароль', 4);
      await shot(t, 'AU23a');
      texts(t, 'AU23a');
      await setF(t, tfs.at(0), u2);
      await setF(t, tfs.at(1), 'newpass123');
      await tapText(t, 'Войти', 5);
      await shot(t, 'AU23');
      texts(t, 'AU23');
      final old = await apiLogin(u2, demoPassword);
      final nw = await apiLogin(u2, 'newpass123');
      return (has('Тест Гггг') && old['_status'] != 200 && nw['_status'] == 200)
          ? null
          : 'вход новым: ${has('Тест Гггг')}, api old=${old['_status']} new=${nw['_status']}';
    });
  });

  testWidgets('AU2 executor/store reg', (t) async {
    await fresh(t, phone: u1);
    await cs(t, 'AU20', () async {
      await openDrawer(t);
      await shot(t, 'AU20_drawer');
      await tapText(t, 'Регистрация исполнителя');
      await shot(t, 'AU20_form');
      texts(t, 'EXECFORM');
      await setF(t, tfs.at(0), 'ИП Тест');
      await setF(t, tfs.at(1), '12345');
      await setF(t, tfs.at(2), 'ул. Тестовая 1');
      await pickAny(t, find.byType(CategoryMultiPicker));
      await shot(t, 'AU20_filled');
      await tapText(t, 'Зарегистрироваться', 3);
      await shot(t, 'AU20a');
      texts(t, 'AU20a');
      final shortErr = hasC('БИН/ИИН заполнен не полностью');
      await setF(t, tfs.at(1), 'abcdefghijkl');
      final letters = curText(t, 1);
      await tapText(t, 'Зарегистрироваться', 3);
      await shot(t, 'AU20b');
      texts(t, 'AU20b');
      return (shortErr && !RegExp('[a-z]').hasMatch(letters))
          ? null
          : 'short=$shortErr letters="$letters"';
    });
    await cs(t, 'AU19', () async {
      await setF(t, tfs.at(1), '');
      await tapText(t, 'Зарегистрироваться', 4);
      await shot(t, 'AU19');
      texts(t, 'AU19');
      return has('Исполнитель') || hasC('Исполнитель') ? null : 'нет вкладки исполнителя';
    });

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
      return null;
    });
  });
}
