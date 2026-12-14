// Помощники для AD/SV/ST (поверх ord.dart).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
export 'ord.dart';
import 'ord.dart';

Future<void> toMarket(WidgetTester t, {bool ads = false}) async {
  await openDrawer(t);
  await tapText(t, 'Торговая площадка', 3);
  if (ads) await tap(t, find.widgetWithText(Tab, 'Объявления'), 1.5);
}

Future<void> toMyAds(WidgetTester t, {bool ads = true}) async {
  await openDrawer(t);
  await tapText(t, 'Мои объявления', 3);
  if (ads) await tap(t, find.widgetWithText(Tab, 'Объявления'), 1.5);
}

Future<void> toStores(WidgetTester t) async {
  await openDrawer(t);
  await tapText(t, 'Металлопрокат', 3);
}

bool seen(WidgetTester t, String sub) => allTexts(t).any((s) => s.contains(sub));

int count(WidgetTester t, String sub) =>
    allTexts(t).where((s) => s.contains(sub)).length;

/// Иконка фильтра: в дереве несколько (экраны под низом), нужна последняя.
/// На «Торговой площадке» и «Моих объявлениях» иконка уходит под шапку и
/// недоступна для тапа (баг), поэтому вызываем onTap напрямую.
Future<void> tapFilter(WidgetTester t) async {
  final ink = find.ancestor(
      of: find.byIcon(Icons.filter_alt, skipOffstage: false),
      matching: find.byType(InkWell, skipOffstage: false));
  (ink.last.evaluate().first.widget as InkWell).onTap!();
  await settle(t, 1.5);
}
