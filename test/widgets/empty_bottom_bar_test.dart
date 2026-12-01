import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/empty_bottom_bar.dart';

// Scaffold снимает нижний системный отступ с тела, как только есть
// bottomNavigationBar. Пустая панель должна сама занять этот отступ,
// иначе контент ложится под индикатор «Домой».
void main() {
  testWidgets('пустая панель держит нижний системный отступ', (tester) async {
    const inset = 34.0;
    await tester.pumpWidget(const MediaQuery(
      data: MediaQueryData(padding: EdgeInsets.only(bottom: inset)),
      child: MaterialApp(
        home: Scaffold(
          body: SizedBox.expand(key: Key('body')),
          bottomNavigationBar: EmptyBottomBar(),
        ),
      ),
    ));
    final body = tester.getRect(find.byKey(const Key('body')));
    final screen = tester.getRect(find.byType(Scaffold));
    expect(screen.bottom - body.bottom, inset);
  });
}
