import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/navigate/header.dart';

// Заголовок шапки: 20 px янтарным по центру; длинный ужимается, но не
// меньше 15 px, и никогда не переносится на вторую строку.
Future<void> _pump(WidgetTester tester, String title, {double width = 390}) =>
    tester.pumpWidget(MaterialApp(
      home: Center(
        child: SizedBox(
          width: width,
          child: Scaffold(
            appBar: HeaderAppBar(
                isMenu: true,
                title: title,
                onTrailing: () {},
                trailing: const Icon(Icons.refresh)),
          ),
        ),
      ),
    ));

double _fontSize(WidgetTester tester, String title) =>
    tester.widget<Text>(find.text(title)).style!.fontSize!;

double _renderedHeight(WidgetTester tester, String title) =>
    tester.getSize(find.text(title)).height;

void main() {
  testWidgets('короткий заголовок остаётся 20 px', (tester) async {
    await _pump(tester, 'Заказы');
    expect(_fontSize(tester, 'Заказы'), 20);
  });

  testWidgets('длинный заголовок ужимается, но не меньше 15 px и в одну строку',
      (tester) async {
    const title = 'Менің хабарландыруларым';
    await _pump(tester, title);
    final size = _fontSize(tester, title);
    expect(size, lessThan(20));
    expect(size, greaterThanOrEqualTo(15));
    expect(tester.widget<Text>(find.text(title)).maxLines, 1);
    expect(_renderedHeight(tester, title), lessThan(30));
  });

  testWidgets(
      'совсем длинный заголовок упирается в 15 px и получает многоточие',
      (tester) async {
    const title = 'Очень длинный заголовок экрана, который никуда не влезет';
    await _pump(tester, title);
    final text = tester.widget<Text>(find.text(title));
    expect(text.style!.fontSize, 15);
    expect(text.overflow, TextOverflow.ellipsis);
    expect(_renderedHeight(tester, title), lessThan(30));
  });
}
