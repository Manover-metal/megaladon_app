import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/dialogs/confirm_dialog.dart';

// Общий диалог подтверждения: «Отмена» и тап мимо дают false, действие — true.
void main() {
  Widget app(void Function(BuildContext) onTap) => MaterialApp(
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

  testWidgets('завершение заказа: отмена — false, подтверждение — true',
      (tester) async {
    bool? result;
    await tester.pumpWidget(app((context) async {
      final l10n = AppLocalizations.of(context)!;
      result = await confirmDialog(context,
          title: l10n.orderCompleteTitle,
          body: l10n.orderCompleteBody,
          confirmLabel: l10n.to_finish_work);
    }));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Завершить работу?'), findsOneWidget);
    expect(find.textContaining('вернуть его в работу'), findsOneWidget);
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(result, isFalse);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Завершить работу'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });
}
