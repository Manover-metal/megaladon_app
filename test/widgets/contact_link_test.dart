import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/contact/contact_link.dart';

Future<void> _pump(WidgetTester tester, Widget child) =>
    tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));

void main() {
  testWidgets('ссылка показывает текст и иконку', (tester) async {
    await _pump(
        tester,
        ContactLink(
            icon: Icons.phone,
            text: '+7 701 234-56-78',
            uri: Uri(scheme: 'tel', path: '+77012345678')));
    expect(find.text('+7 701 234-56-78'), findsOneWidget);
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byType(InkWell), findsOneWidget);
  });

  testWidgets('скрытый контакт не кликается и показывает подсказку',
      (tester) async {
    await _pump(
        tester,
        const MaskedContact(
            text: '+7 701 ··· ·· ··', hint: 'Номер откроется с подпиской'));
    expect(find.text('+7 701 ··· ·· ··'), findsOneWidget);
    expect(find.text('Номер откроется с подпиской'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    expect(find.byType(InkWell), findsNothing);
  });
}
