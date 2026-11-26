import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/service_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/card/service_card.dart';

ServiceModel _service({int? price, List<String> categories = const []}) =>
    ServiceModel.fromJson({
      'id': 1,
      'title': 'Токарные работы',
      'description': 'Описание',
      'price': price,
      'categories': [
        for (var i = 0; i < categories.length; i++)
          {'id': i + 1, 'name': categories[i]},
      ],
    });

// ServiceCard зовёт AppLocalizations.of(context)! — без делегатов упадёт
// на null check ещё до проверки цены.
Future<void> _pumpCard(WidgetTester tester, ServiceModel service) =>
    tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('ru'),
      home: Scaffold(body: ServiceCard(service: service)),
    ));

Iterable<String> _texts(WidgetTester tester) =>
    tester.widgetList<Text>(find.byType(Text)).map((text) => text.data ?? '');

void main() {
  testWidgets('с ценой карточка пишет «от … ₸»', (tester) async {
    await _pumpCard(tester, _service(price: 20000));
    expect(_texts(tester).any((t) => t.startsWith('от') && t.contains('₸')),
        isTrue);
  });

  testWidgets('без цены строки с ₸ нет', (tester) async {
    await _pumpCard(tester, _service(price: null));
    expect(_texts(tester).any((t) => t.contains('₸')), isFalse);
  });

  testWidgets('без категории, города и фото карточка строится', (tester) async {
    await _pumpCard(tester, _service());
    expect(find.text('Токарные работы'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('карточка услуги не импортирует код объявлений', () {
    final source = File('lib/presentation/widgets/card/service_card.dart')
        .readAsStringSync();
    expect(source, isNot(contains('ad_card.dart')));
  });

  testWidgets('две категории — в одной строке с многоточием', (tester) async {
    await _pumpCard(tester, _service(categories: ['Лазерная резка', 'Гибка']));
    final text = tester.widget<Text>(find.text('Лазерная резка, Гибка'));
    expect(text.maxLines, 1);
    expect(text.overflow, TextOverflow.ellipsis);
    expect(tester.takeException(), isNull);
  });
}
