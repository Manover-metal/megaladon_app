// Общие помощники для групп SM/AU/PR (поверх harness.dart).
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/city_picker.dart';

import 'harness.dart';

export 'harness.dart';

final tfs = find.byType(TextField);

bool has(String t) => find.text(t).evaluate().isNotEmpty;
bool hasC(String t) =>
    find.textContaining(t, skipOffstage: false).evaluate().isNotEmpty;

/// Все видимые строки (для отладки и проверок), печатается в лог.
List<String> texts(WidgetTester tester, [String tag = '']) {
  final out = <String>[];
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = w.data ?? w.textSpan?.toPlainText() ?? '';
    if (s.isNotEmpty) out.add(s);
  }
  // ignore: avoid_print
  print('TEXTS[$tag]: ${out.join(' | ')}');
  return out;
}

Future<void> tapText(WidgetTester t, String s, [double after = 1.5]) async {
  await tap(t, find.text(s), after);
}

Future<void> tapIcon(WidgetTester t, IconData i, [double after = 1.5]) async {
  await tap(t, find.byIcon(i), after);
}

/// Гость: нижняя вкладка «Профиль» → «Продолжить» → экран входа.
Future<void> guestToLogin(WidgetTester t) async {
  await tap(t, find.text('Профиль').last);
  await tapText(t, 'Продолжить');
}

/// Заполняет форму входа (экран входа уже открыт) и жмёт «Войти».
Future<void> fillLogin(WidgetTester t, String phone, String pw,
    {bool submit = true}) async {
  await type(t, tfs.at(0), phone);
  await type(t, tfs.at(1), pw);
  if (submit) await tapText(t, 'Войти', 4);
}

Future<void> openDrawer(WidgetTester t) async {
  await tapIcon(t, Icons.menu, 1.2);
}

/// Выбор города на экране выбора.
Future<void> pickCity(WidgetTester t, String city) async {
  await tap(t, find.byType(CityPicker).first);
  await setF(t, tfs.first, city);
  await tap(t, find.descendant(of: find.byType(ListTile), matching: find.text(city)), 0.5);
  await tapText(t, 'Выбрать', 1.5);
}

Future<void> backBtn(WidgetTester t) async {
  await tapIcon(t, Icons.arrow_back_ios_new, 1.2);
}

// ---------- прямой доступ к API (предусловия) ----------
Future<Map<String, dynamic>> api(String method, String path,
    {Map<String, dynamic>? body, String? token}) async {
  final c = HttpClient();
  final r = await c.openUrl(method, Uri.parse('$standUrl$path'));
  r.headers.set('Accept', 'application/json');
  r.headers.set('Content-Type', 'application/json');
  if (token != null) r.headers.set('Authorization', 'Bearer $token');
  if (body != null) r.add(utf8.encode(jsonEncode(body)));
  final resp = await r.close();
  final s = await resp.transform(utf8.decoder).join();
  c.close();
  Map<String, dynamic> j;
  try {
    j = jsonDecode(s) as Map<String, dynamic>;
  } catch (_) {
    j = {'raw': s};
  }
  j['_status'] = resp.statusCode;
  return j;
}

const smsCode = '101010';

/// Регистрирует и подтверждает пользователя через API. Возвращает ответ confirm.
Future<Map<String, dynamic>> apiRegister(String phone, String name,
    {String password = demoPassword, int cityId = 1}) async {
  await api('POST', '/auth/register', body: {
    'name': name,
    'phone': phone,
    'password': password,
    'password_confirmation': password,
    'city_id': cityId,
  });
  return api('POST', '/auth/confirm-code',
      body: {'phone': phone, 'code': smsCode});
}

Future<Map<String, dynamic>> apiLogin(String phone, String pw) =>
    api('POST', '/auth/login', body: {'phone': phone, 'password': pw});

String ph(String raw) => raw; // номер как +7XXXXXXXXXX

/// Прогон кейса: body возвращает null (PASS), 'OK:...' (PASS с заметкой) или текст ошибки (FAIL).
Future<void> cs(WidgetTester t, String id, Future<String?> Function() body) async {
  String? r;
  try {
    r = await body();
  } catch (e, st) {
    // ignore: avoid_print
    print('ERR[$id]: $e\n${st.toString().split('\n').take(14).join('\n')}');
    r = 'исключение: ${e.toString().split('\n').first}';
  }
  final ok = r == null || r.startsWith('OK');
  verdict(id, ok, r == null ? '' : r.replaceAll('\n', ' '));
}

String curText(WidgetTester t, int i) =>
    (tfs.at(i).evaluate().first.widget as TextField).controller!.text;

/// Надёжный ввод: сначала очистка (сбрасывает состояние маски телефона), затем текст.
Future<void> setF(WidgetTester t, Finder f, String text) async {
  await t.ensureVisible(f.first);
  await t.tap(f.first, warnIfMissed: false);
  await settle(t, 0.4);
  await t.enterText(f.first, '');
  await settle(t, 0.3);
  await t.enterText(f.first, text);
  await settle(t, 0.5);
  FocusManager.instance.primaryFocus?.unfocus();
  await settle(t, 0.5);
}

/// Холодный перезапуск приложения внутри одного теста (дерево сбрасывается).
Future<void> fresh(WidgetTester t, {String? phone}) async {
  runApp(const SizedBox());
  await settle(t, 1);
  await launch(t, phone: phone);
}

Future<void> enterPin(WidgetTester t, String code) async {
  final pin = find.byType(EditableText);
  await t.tap(pin.first, warnIfMissed: false);
  await settle(t, 0.4);
  await t.enterText(pin.first, code);
  await settle(t, 0.5);
}

/// Выбор первой доступной категории/типа на экране выбора (дерево, чекбоксы или список).
Future<void> pickAny(WidgetTester t, Finder picker) async {
  await tap(t, picker);
  await waitFor(t, find.byType(ListTile), 10);
  for (var i = 0; i < 4; i++) {
    final br = find.ancestor(
        of: find.byIcon(Icons.chevron_right), matching: find.byType(ListTile));
    if (br.evaluate().isEmpty) break;
    await tap(t, br.first, 1);
  }
  final cb = find.byType(Checkbox);
  if (cb.evaluate().isNotEmpty) {
    await tap(t, cb.first, 0.5);
  } else {
    await tap(t, find.byType(ListTile).first, 0.5);
  }
  await tap(t, find.byType(ElevatedButton).last, 1.5);
}

String newBase() =>
    '${DateTime.now().millisecondsSinceEpoch ~/ 1000 % 9000 * 10}';
String np(String base, int n) =>
    '+770910${(int.parse(base) + n).toString().padLeft(5, '0')}';

void mark(String s) {
  // ignore: avoid_print
  print('MARK:$s:${DateTime.now().toIso8601String()}');
}

/// Регистрация + подтверждение; возвращает токен.
Future<String> apiUser(String phone, String name) async {
  final r = await apiRegister(phone, name);
  return (r['token'] ?? '') as String;
}

Future<Map<String, dynamic>> apiMakeExecutor(String token, String name) =>
    api('POST', '/auth/register-executor',
        token: token,
        body: {
          'name': name,
          'full_address': 'ул. Тестовая 1',
          'services': [2]
        });

/// Нажатие кнопки отправки: сначала снимаем фокус с поля (первый тап после ввода иногда «съедается»).
Future<void> submit(WidgetTester t, String label, [double after = 6]) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await settle(t, 0.8);
  await tapText(t, label, after);
}
