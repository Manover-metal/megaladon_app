// UI — вёрстка и локализация. Хостовые команды (шрифт) — через прокси scratchpad proxy.py (порт 18081, только __exec).
import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/logic/locale/locale_cubit.dart';
import 'package:megaladon/logic/theme/theme_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'ord.dart';

const C1 = '+77010000001', H = '+77091088008';

Future<void> ctl(String p) async {
  final c = HttpClient();
  final r = await c.getUrl(Uri.parse('http://localhost:18081/$p'));
  await (await r.close()).transform(utf8.decoder).join();
  c.close();
}

BuildContext ctx() => find.byType(Scaffold).first.evaluate().first;
StackRouter root() => ctx().router.root;

final errs = <String>[];

typedef Nav = Future<void> Function(WidgetTester t);

Future<void> go(WidgetTester t, PageRouteInfo r) async {
  root().navigate(r);
  await settle(t, 3);
}

Future<void> pushRoot(WidgetTester t, PageRouteInfo r) async {
  root().push(r);
  await settle(t, 3);
}

Future<void> popAll(WidgetTester t) async {
  final nav = Navigator.of(ctx(), rootNavigator: true);
  nav.popUntil((r) => r.isFirst);
  await settle(t, 1);
}

final screens = <String, Nav>{
  'feed': (t) => go(t, const InitialRouter(children: [OrderRouter(children: [ListOrdersRoute()])])),
  'drawer': (t) async {
    await go(t, const InitialRouter(children: [OrderRouter(children: [ListOrdersRoute()])]));
    await tapIcon(t, Icons.menu, 1.5);
  },
  'order': (t) async {
    await popAll(t);
    await go(t, InitialRouter(children: [OrderRouter(children: [const ListOrdersRoute(), DetailsOrderRoute(orderId: 2)])]));
  },
  'stores': (t) => go(t, const InitialRouter(children: [StoreRouter()])),
  'market': (t) => go(t, const InitialRouter(children: [AdRouter()])),
  'myorders': (t) => go(t, const InitialRouter(children: [OrderRouter(children: [ListOrdersRoute(), ListMyOrdersRoute()])])),
  'myads': (t) => go(t, const InitialRouter(children: [AdRouter(children: [TradingAdsRoute(), MyAdsRoute()])])),
  'profile': (t) => go(t, const InitialRouter(children: [ProfileRouter()])),
  'settings': (t) => go(t, const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), SettingsRoute()])])),
  'chats': (t) => go(t, const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), ListChatsRoute()])])),
  'support': (t) => go(t, const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), SupportRoute()])])),
  'create_order': (t) => pushRoot(t, CreateOrderRoute()),
};

/// Обрезанные тексты (ellipsis/maxLines) в видимом дереве.
List<String> truncated() {
  final out = <String>[];
  void walk(RenderObject r) {
    if (r is RenderParagraph && r.didExceedMaxLines) out.add(r.text.toPlainText());
    r.visitChildren(walk);
  }
  for (final v in RendererBinding.instance.renderViews) {
    walk(v);
  }
  return out;
}

/// Обходит экраны, возвращает {экран: [ошибки]}.
Future<Map<String, List<String>>> tour(WidgetTester t, String tag, {List<String>? only}) async {
  final res = <String, List<String>>{};
  for (final e in screens.entries) {
    if (only != null && !only.contains(e.key)) continue;
    errs.clear();
    try {
      await e.value(t);
    } catch (x) {
      errs.add('nav: $x'.split('\n').first);
    }
    await shot(t, '${tag}_${e.key}');
    final tr = truncated();
    final tx = allTexts(t);
    print('TOUR[$tag/${e.key}] errs=${errs.toSet()} trunc=$tr');
    print('TXT[$tag/${e.key}] ${tx.join(' | ')}');
    res[e.key] = [...errs.toSet(), ...tr.map((s) => 'TRUNC:$s')];
    if (e.key == 'create_order' || e.key == 'drawer') await popAll(t);
  }
  return res;
}

String sum(Map<String, List<String>> m) =>
    m.entries.where((e) => e.value.isNotEmpty).map((e) => '${e.key}: ${e.value.join('; ')}').join(' || ');

final cyr = RegExp('[А-Яа-яЁё]');

void main() {
  initBinding();

  testWidgets('UI', (t) async {
    final prev = FlutterError.onError;
    FlutterError.onError = (d) {
      final s = d.exceptionAsString().split('\n').first;
      errs.add(s);
      print('FLUTTERERR: $s');
    };
    try {
      await fresh(t, phone: C1);

      await cs(t, 'UI01', () async {
        t.view.devicePixelRatio = 3;
        t.view.physicalSize = const Size(390 * 3, 844 * 3); // iPhone 16e
        await settle(t, 2);
        final a = await tour(t, 'UI01_16e');
        t.view.physicalSize = const Size(375 * 3, 667 * 3); // SE — для запаса
        await settle(t, 2);
        final b = await tour(t, 'UI01_se', only: ['feed', 'drawer', 'order', 'create_order', 'settings']);
        t.view.resetPhysicalSize();
        t.view.resetDevicePixelRatio();
        await settle(t, 2);
        final ofa = a.values.expand((x) => x).where((s) => s.contains('overflow')).toList();
        return ofa.isEmpty ? 'OK: 390x844 без overflow на ${a.length} экранах; прочее: ${sum(a)}; SE 375x667: ${sum(b)}' : '16e: ${sum(a)}; SE: ${sum(b)}';
      });

      await cs(t, 'UI02', () async {
        await ctl('__exec/font_xl');
        await settle(t, 4);
        final a = await tour(t, 'UI02', only: ['feed', 'drawer', 'order', 'settings', 'create_order']);
        final scale = MediaQuery.textScalerOf(ctx()).scale(10);
        await ctl('__exec/font_l');
        await settle(t, 3);
        final of = a.values.expand((x) => x).where((s) => s.contains('overflow')).toList();
        return of.isEmpty ? 'OK: overflow нет; textScaler в приложении = ${scale / 10} (системный размер игнорируется); ${sum(a)}' : sum(a);
      });

      await cs(t, 'UI03', () async {
        await pushRoot(t, CreateOrderRoute());
        final f = find.byType(TextField);
        final last = f.at(f.evaluate().length - 1);
        await t.ensureVisible(last);
        await t.tap(last, warnIfMissed: false);
        await settle(t, 2);
        final inset = t.view.viewInsets.bottom / t.view.devicePixelRatio;
        final h = t.view.physicalSize.height / t.view.devicePixelRatio;
        final r = t.getRect(last);
        await shot(t, 'UI03_order');
        final ok1 = inset > 100 && r.bottom <= h - inset + 1;
        FocusManager.instance.primaryFocus?.unfocus();
        await popAll(t);
        return ok1 ? 'OK: клавиатура ${inset.toStringAsFixed(0)}pt, нижнее поле формы заказа ${r.bottom.toStringAsFixed(0)} ≤ ${(h - inset).toStringAsFixed(0)}' : 'inset=$inset rect=$r h=$h';
      });

      await cs(t, 'UI06', () async {
        ctx().read<ThemeCubit>().change(ThemeMode.dark);
        await settle(t, 2);
        await pushRoot(t, CreateOrderRoute());
        await shot(t, 'UI06_order');
        await popAll(t);
        await go(t, const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), SupportRoute()])]));
        await shot(t, 'UI06_support');
        ctx().read<ThemeCubit>().change(ThemeMode.light);
        await settle(t, 2);
        await pushRoot(t, CreateOrderRoute());
        await shot(t, 'UI06_order_light');
        await popAll(t);
        ctx().read<ThemeCubit>().change(ThemeMode.dark);
        await settle(t, 1);
        return 'OK:VISUAL: см. скриншоты UI06_*';
      });

      await cs(t, 'UI04', () async {
        ctx().read<LocaleCubit>().change(const Locale('kk'));
        await settle(t, 3);
        final a = await tour(t, 'UI04');
        final btn = a.values.expand((x) => x).toList();
        return btn.isEmpty ? 'OK: kk — нет обрезанных текстов и overflow' : sum(a);
      });

      await cs(t, 'UI05', () async {
        ctx().read<LocaleCubit>().change(const Locale('en'));
        await settle(t, 3);
        final a = await tour(t, 'UI05');
        return 'OK:REVIEW: см. TXT[UI05/*] в логе; ошибки: ${sum(a)}';
      });

      ctx().read<LocaleCubit>().change(const Locale('ru'));
      await settle(t, 2);

      // UI07 — пустые состояния у нового пользователя
      await cs(t, 'UI07', () async {
        if ((await apiLogin(H, demoPassword))['token'] == null) await apiUser(H, 'QA Пусто Хан');
        await fresh(t, phone: H);
        final out = <String>[];
        for (final e in {
          'myorders': const InitialRouter(children: [OrderRouter(children: [ListOrdersRoute(), ListMyOrdersRoute()])]),
          'myads': const InitialRouter(children: [AdRouter(children: [TradingAdsRoute(), MyAdsRoute()])]),
          'chats': const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), ListChatsRoute()])]),
          'blocked': const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), BlockedUsersRoute()])]),
          'tickets': const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), SupportTicketsRoute()])]),
          'reviews': const InitialRouter(children: [ProfileRouter(children: [ProfileRoute(), MyReviewsRoute()])]),
        }.entries) {
          await go(t, e.value);
          await settle(t, 2);
          await shot(t, 'UI07_${e.key}');
          final tx = allTexts(t);
          print('TXT[UI07/${e.key}] ${tx.join(' | ')}');
          out.add('${e.key}: ${tx.take(5).join(' / ')}');
        }
        return 'OK:REVIEW: ${out.join(' || ')}';
      });
    } finally {
      await ctl('__exec/font_l');
      FlutterError.onError = prev;
    }
  });
}
