import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/offer_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/card/offer_card.dart';

// Чат есть на экране «Подробнее», поэтому в карточке отклика его кнопки нет.
void main() {
  testWidgets('в карточке отклика одна кнопка — «Подробнее», без «Чат»',
      (tester) async {
    final offer =
        OfferModel(id: 1, price: 1000, date: '3 дня', comment: 'Сделаем');
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('ru'),
      home: Scaffold(body: OfferCard(offer: offer, orderId: 7)),
    ));

    expect(find.text('Подробнее'), findsOneWidget);
    expect(find.text('Чат'), findsNothing);
  });
}
