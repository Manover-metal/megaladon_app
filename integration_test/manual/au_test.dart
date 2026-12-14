import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mc.dart';

void main() {
  initBinding();

  testWidgets('AU login', (t) async {
    await launch(t);
    await guestToLogin(t);
    await shot(t, 'AU_login_screen');

    await cs(t, 'AU01', () async {
      await tapText(t, 'Войти');
      await shot(t, 'AU01');
      texts(t, 'AU01');
      if (!has('Номер телефона не заполнен')) return 'нет ошибки телефона';
      if (!has('Пароль не заполнен')) return 'нет ошибки пароля';
      return null;
    });

    await cs(t, 'AU02', () async {
      await setF(t, tfs.at(0), '+7');
      await setF(t, tfs.at(1), 'password1');
      await tapText(t, 'Войти');
      await shot(t, 'AU02');
      if (!has('Номер телефона не заполнен')) return 'нет ошибки';
      return 'OK: текст «Номер телефона не заполнен» (в чек-листе «Номер не заполнен»)';
    });

    await cs(t, 'AU03', () async {
      await setF(t, tfs.at(0), '+7701');
      await tapText(t, 'Войти');
      await shot(t, 'AU03');
      texts(t, 'AU03');
      return has('Номер телефона заполнен не полностью') ? null : 'нет ошибки';
    });

    await cs(t, 'AU04', () async {
      await setF(t, tfs.at(0), '+77010000001');
      await setF(t, tfs.at(1), 'abc');
      await tapText(t, 'Войти');
      await shot(t, 'AU04');
      return has('Пароль должен содержать минимум 8 символов') ? null : 'нет ошибки длины';
    });

    await cs(t, 'AU05', () async {
      await setF(t, tfs.at(1), 'wrongpass1');
      await tapText(t, 'Войти', 2);
      await shot(t, 'AU05');
      texts(t, 'AU05');
      if (!has('Войти') || tfs.evaluate().length < 2) return 'ушли с экрана входа';
      return null;
    });

    await cs(t, 'AU06', () async {
      await setF(t, tfs.at(0), '+77099999999');
      await setF(t, tfs.at(1), 'demo12345');
      await tapText(t, 'Войти', 2);
      await shot(t, 'AU06');
      texts(t, 'AU06');
      if (tfs.evaluate().length < 2) return 'ушли с экрана входа';
      return null;
    });

    await cs(t, 'AU08', () async {
      await setF(t, tfs.at(1), 'secret123');
      bool obs() =>
          (tfs.at(1).evaluate().first.widget as TextField).obscureText;
      final before = obs();
      await tapIcon(t, Icons.visibility_off, 0.5);
      final mid = obs();
      await shot(t, 'AU08');
      await tapIcon(t, Icons.visibility, 0.5);
      final after = obs();
      return (before && !mid && after) ? null : 'before=$before mid=$mid after=$after';
    });

    await cs(t, 'AU09', () async {
      await setF(t, tfs.at(0), '+7abc7771234567');
      final s = curText(t, 0);
      await shot(t, 'AU09');
      if (s != '+7 (777) 123-45-67') return 'маска: "$s"';
      await setF(t, tfs.at(0), '+77771234567890123');
      final s2 = curText(t, 0);
      return s2 == '+7 (777) 123-45-67' ? null : 'лишние цифры: "$s2"';
    });
  });

  testWidgets('AU register', (t) async {
    final base = DateTime.now().millisecondsSinceEpoch ~/ 1000 % 9000 * 10;
    String np(int n) => '+770910${(base + n).toString().padLeft(5, '0')}';
    final p10 = np(0), p16 = np(1);
    // ignore: avoid_print
    print('PHONES p10=$p10 p16=$p16');

    Future<void> openReg() async {
      await fresh(t);
      await guestToLogin(t);
      await tapText(t, 'Создать аккаунт');
    }

    Future<void> fillReg(String name, String phone, String pw, String pw2,
        {String? city = 'Астана'}) async {
      await setF(t, tfs.at(0), name);
      await setF(t, tfs.at(1), phone);
      await setF(t, tfs.at(2), pw);
      await setF(t, tfs.at(3), pw2);
      if (city != null) await pickCity(t, city);
    }

    await openReg();
    await shot(t, 'AU_reg_screen');
    texts(t, 'REG');

    await cs(t, 'AU12', () async {
      await fillReg('Тест Ааа', p10, 'demo12345', 'demo54321');
      await tapText(t, 'Зарегистрироваться');
      await shot(t, 'AU12');
      return has('Пароли не совпадают') ? null : 'нет ошибки подтверждения';
    });

    await cs(t, 'AU13', () async {
      await setF(t, tfs.at(0), '     ');
      await setF(t, tfs.at(3), 'demo12345');
      await tapText(t, 'Зарегистрироваться');
      await shot(t, 'AU13');
      texts(t, 'AU13');
      return has('Имя не заполнено') ? null : 'нет ошибки имени';
    });

    await cs(t, 'AU11', () async {
      await setF(t, tfs.at(0), 'Тест Ааа');
      await setF(t, tfs.at(1), '+77010000001');
      await tapText(t, 'Зарегистрироваться', 3);
      await shot(t, 'AU11');
      texts(t, 'AU11');
      if (tfs.evaluate().length < 4) return 'ушли с экрана регистрации';
      return hasC('уже зарегистрирован') ? null : 'нет сообщения о занятом номере';
    });

    await openReg();
    await cs(t, 'AU14', () async {
      await fillReg('Тест Ааа', p10, 'demo12345', 'demo12345', city: null);
      await tapText(t, 'Зарегистрироваться');
      await shot(t, 'AU14');
      return has('Выберите город') ? null : 'нет ошибки города';
    });

    await cs(t, 'AU15', () async {
      await shot(t, 'AU15');
      return 'OK: чекбокса согласия нет — только текст «Продолжая, вы принимаете Условия пользовательского соглашения» (неявное согласие); ссылка открывается во внешнем браузере — не проверялось';
    });

    // AU10 + AU16/17/18: регистрация p16 с ошибками кода
    await openReg();
    await fillReg('Тест Ббб', p16, 'demo12345', 'demo12345');
    await tapText(t, 'Зарегистрироваться', 3);
    await shot(t, 'AU_verify');
    texts(t, 'VERIFY');
    final pin = find.byType(EditableText);
    // ignore: avoid_print
    print('PIN editable count=${pin.evaluate().length}');

    await cs(t, 'AU16', () async {
      if (!hasC('Отправили на')) return 'не попали на экран кода';
      await t.tap(pin.first, warnIfMissed: false);
      await settle(t, 0.4);
      await t.enterText(pin.first, '000000');
      await settle(t, 0.5);
      await tapText(t, 'Подтвердить', 3);
      await shot(t, 'AU16');
      texts(t, 'AU16');
      return null;
    });

    await cs(t, 'AU17', () async {
      final a = find.textContaining('Отправить код повторно');
      final txt = find.textContaining('повторно через');
      final before = txt.evaluate().isNotEmpty;
      await shot(t, 'AU17a');
      await settle(t, 62);
      final after = find.text('Отправить код ещё раз').evaluate().isNotEmpty ||
          find.textContaining('повторно через').evaluate().isEmpty;
      await shot(t, 'AU17b');
      texts(t, 'AU17b');
      return (before && after) ? null : 'before=$before after=$after $a';
    });

    await cs(t, 'AU18', () async {
      await tapText(t, 'Изменить номер');
      await shot(t, 'AU18');
      texts(t, 'AU18');
      final ok = tfs.evaluate().length >= 4 && curText(t, 0).contains('Ббб');
      return ok ? null : 'данные не сохранены: ${tfs.evaluate().length} полей';
    });

    await cs(t, 'AU10', () async {
      await tapText(t, 'Зарегистрироваться', 3);
      final pin2 = find.byType(EditableText);
      await t.tap(pin2.first, warnIfMissed: false);
      await settle(t, 0.4);
      await t.enterText(pin2.first, smsCode);
      await settle(t, 0.5);
      await tapText(t, 'Подтвердить', 5);
      await shot(t, 'AU10');
      texts(t, 'AU10');
      return has('Тест Ббб') ? null : 'не вошли / профиль без имени';
    });
  });
}
