import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/chat/linkified_text.dart';

void main() {
  test('находит ссылки и телефоны', () {
    const text = 'Сайт https://example.com, www.qa.kz и +7 701 123-45-67, код 1234';
    final found =
        LinkifiedText.pattern.allMatches(text).map((m) => m.group(0)).toList();
    expect(found, ['https://example.com', 'www.qa.kz', '+7 701 123-45-67']);
    expect(LinkifiedText.uriFor('+7 701 123-45-67').toString(), 'tel:+77011234567');
    expect(LinkifiedText.uriFor('www.qa.kz').toString(), 'https://www.qa.kz');
  });

  testWidgets('рисует ссылку отдельным span', (t) async {
    await t.pumpWidget(const MaterialApp(
        home: Scaffold(body: LinkifiedText('см. https://a.kz тут'))));
    expect(find.textContaining('https://a.kz', findRichText: true), findsOneWidget);
  });
}
