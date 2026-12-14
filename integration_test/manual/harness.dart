// Каркас ручного прогона на симуляторе против e2e-стенда (docker-compose.e2e.yml).
// Запуск: integration_test/manual/run.sh <файл_теста> <device_id>
// shot('<id>') печатает «SHOT:<id>», хост снимает экран симулятора.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:is_first_run/is_first_run.dart';
import 'package:megaladon/core/app_config.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/core/get.dart';
import 'package:megaladon/core/locale_storage/secure_locale_storage.dart';
import 'package:megaladon/data/repositories/auth/auth_repository.dart';
import 'package:megaladon/firebase_options.dart';
import 'package:megaladon/main.dart';

const standUrl = String.fromEnvironment('STAND',
    defaultValue: 'http://localhost:18080/api');
const demoPassword = 'demo12345';

IntegrationTestWidgetsFlutterBinding initBinding() {
  final b = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  b.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  return b;
}

bool _inited = false;

/// Запускает приложение. phone != null — заранее входит этим аккаунтом,
/// иначе — гость (сессия стирается).
Future<void> launch(WidgetTester tester, {String? phone}) async {
  if (!_inited) {
    await dotenv.load(fileName: '.env');
    final env = Map.of(dotenv.env)..['BASE_URL'] = standUrl;
    dotenv.loadFromString(
        envString: env.entries.map((e) => '${e.key}=${e.value}').join('\n'));
    await initializeGetIt();
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    ApiService.initialize();
    await AppConfig.init();
    await IsFirstRun.isFirstCall();
    _inited = true;
  }
  final auth = AuthRepository(localeStorage: SecureLocaleStorageImpl());
  await auth.delete();
  if (phone != null) {
    await auth.write(await auth.login(phone: phone, password: demoPassword));
  }
  runApp(App());
  await settle(tester, 6);
}

/// Живое ожидание: pumpAndSettle виснет на бесконечных анимациях.
Future<void> settle(WidgetTester tester, [double seconds = 2]) async {
  for (var i = 0; i < seconds * 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Ждёт появления виджета до timeout секунд.
Future<bool> waitFor(WidgetTester tester, Finder f, [int timeout = 10]) async {
  for (var i = 0; i < timeout * 10; i++) {
    if (f.evaluate().isNotEmpty) return true;
    await tester.pump(const Duration(milliseconds: 100));
  }
  return false;
}

Future<void> tap(WidgetTester tester, Finder f, [double after = 1.5]) async {
  await tester.ensureVisible(f.first);
  await tester.tap(f.first, warnIfMissed: false);
  await settle(tester, after);
}

Future<void> type(WidgetTester tester, Finder f, String text) async {
  await tester.ensureVisible(f.first);
  await tester.enterText(f.first, text);
  await settle(tester, 0.5);
}

/// Снимок экрана хостом (run.sh ловит строку в выводе).
Future<void> shot(WidgetTester tester, String id) async {
  await settle(tester, 0.5);
  // ignore: avoid_print
  print('SHOT:$id');
  await settle(tester, 1.5);
}

/// Итог кейса — run.sh собирает их в results.txt.
void verdict(String id, bool ok, [String note = '']) {
  // ignore: avoid_print
  print('CASE:$id:${ok ? 'PASS' : 'FAIL'}:$note');
}
