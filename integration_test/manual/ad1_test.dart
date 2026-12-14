import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mk.dart';

void main() {
  initBinding();

  testWidgets('pre-flip: empty feeds, moderation chips', (t) async {
    await fresh(t);
    await cs(t, 'AD01', () async {
      await toMarket(t, ads: true);
      await shot(t, 'AD01');
      texts(t, 'AD01');
      return seen(t, 'QA-AD') ? 'в ленте гостя уже есть объявления' : null;
    });
    await cs(t, 'SV01a', () async {
      await tap(t, find.widgetWithText(Tab, 'Услуги'), 1.5);
      await shot(t, 'SV01a');
      texts(t, 'SV01a');
      return seen(t, 'QA-SV') ? 'в ленте гостя уже есть услуги' : null;
    });
    await cs(t, 'ST01', () async {
      await toStores(t);
      await shot(t, 'ST01');
      texts(t, 'ST01');
      return seen(t, 'QA-ST') ? null : 'нет магазинов в списке';
    });
    await fresh(t, phone: '+77093010002');
    await cs(t, 'AD16', () async {
      await toMyAds(t);
      await shot(t, 'AD16');
      texts(t, 'AD16');
      if (!seen(t, 'На проверке')) return 'нет бейджа «На проверке» в Моих объявлениях';
      await tap(t, find.textContaining('QA-AD 22'), 3);
      await shot(t, 'AD16d');
      texts(t, 'AD16d');
      return seen(t, 'Объявление на проверке') ? null : 'нет баннера модерации в деталях';
    });
    await fresh(t, phone: '+77020000008');
    await cs(t, 'SV15', () async {
      await toMyAds(t, ads: false);
      await shot(t, 'SV15');
      texts(t, 'SV15');
      if (!seen(t, 'На проверке')) return 'нет бейджа у услуги';
      await tap(t, find.textContaining('QA-SV 18'), 3);
      await shot(t, 'SV15d');
      texts(t, 'SV15d');
      return null;
    });
  });
}
