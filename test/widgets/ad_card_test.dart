import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/advert_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/card/ad_card.dart';

AdvertModel _advert({int? price}) => AdvertModel.fromJsonAll({
      'id': 1,
      'title': 'Токарные работы',
      'description': 'Описание',
      'price': price,
    });

// AdCard зовёт AppLocalizations.of(context)! — без делегатов упадёт на null
// check ещё до проверки цены.
Future<void> _pumpCard(WidgetTester tester, AdvertModel advert) =>
    tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('ru'),
      home: Scaffold(body: AdCard(advert: advert)),
    ));

bool _hasPriceText(WidgetTester tester) => tester
    .widgetList<Text>(find.byType(Text))
    .any((text) => text.data?.contains('₸') ?? false);

void main() {
  testWidgets('объявление с ценой показывает цену без «от»', (tester) async {
    await _pumpCard(tester, _advert(price: 20000));

    expect(_hasPriceText(tester), isTrue);
    expect(find.textContaining('от '), findsNothing);
  });

  testWidgets('без цены строки цены нет', (tester) async {
    await _pumpCard(tester, _advert());

    expect(_hasPriceText(tester), isFalse);
  });
}
