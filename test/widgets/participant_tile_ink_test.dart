import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/user_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/section/content_section.dart';
import 'package:megaladon/presentation/widgets/tiles/user_tile.dart';

// Плитка участника в карточке: волна нажатия должна покрывать всю карточку,
// а не область внутри её отступа.
void main() {
  testWidgets('InkWell плитки совпадает с карточкой', (tester) async {
    final user = UserModel.fromJson({'id': 1, 'name': 'Данияр'});
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ContentSection(
          title: 'Заказчик',
          padding: EdgeInsets.zero,
          child: UserTile(user: user, onTap: () {}),
        ),
      ),
    ));
    expect(tester.getRect(find.byType(InkWell)),
        tester.getRect(find.byType(CardBox)));
    expect(tester.takeException(), isNull);
  });
}
