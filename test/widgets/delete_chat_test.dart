import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/chat/delete_chat.dart';

Widget _app(void Function(BuildContext) onTap) => MaterialApp(
      locale: const Locale('ru'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => onTap(context),
            child: const Text('open'),
          ),
        ),
      ),
    );

void main() {
  testWidgets('подтверждение объясняет, что чат пропадёт только у себя',
      (tester) async {
    bool? result;
    await tester.pumpWidget(_app(
        (context) async => result = await confirmDeleteChat(context)));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Удалить чат?'), findsOneWidget);
    expect(find.textContaining('только у вас'), findsOneWidget);

    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(result, isFalse);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });
}
