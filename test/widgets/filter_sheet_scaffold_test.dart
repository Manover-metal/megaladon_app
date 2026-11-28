import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';

final _rows = List.generate(30, (i) => 'row ' + i.toString());

// Общий каркас шторки фильтров: ручка, заголовок с «Сбросить», прокручиваемое
// тело и кнопка «Применить», прижатая к низу и не уезжающая под клавиатуру.
void main() {
  testWidgets('каркас показывает заголовок, сброс, тело и кнопку применить',
      (tester) async {
    var reset = 0;
    var applied = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: FilterSheetScaffold(
          title: 'Фильтр',
          resetLabel: 'Сбросить',
          applyLabel: 'Применить',
          onReset: () => reset++,
          onApply: () => applied++,
          children: [
            for (final row in _rows) SizedBox(height: 40, child: Text(row)),
          ],
        ),
      ),
    ));

    expect(find.text('Фильтр'), findsOneWidget);
    await tester.tap(find.text('Сбросить'));
    await tester.tap(find.text('Применить'));
    expect(reset, 1);
    expect(applied, 1);

    // Длинное тело прокручивается, кнопка при этом остаётся на экране.
    expect(find.text('row 0'), findsOneWidget);
    expect(find.text('row 29'), findsNothing);
    await tester.drag(find.text('row 5'), const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(find.text('row 29'), findsOneWidget);
    expect(find.text('Применить'), findsOneWidget);
  });

  testWidgets('подпись секции — как подпись поля: обычный шрифт, secondary',
      (tester) async {
    await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: FilterSectionLabel('Цена, ₸'))));
    final text = tester.widget<Text>(find.text('Цена, ₸'));
    final scheme = Theme.of(tester.element(find.text('Цена, ₸'))).colorScheme;
    expect(text.style!.fontSize, isNull);
    expect(text.style!.fontWeight, isNull);
    expect(text.style!.color, scheme.secondary);
  });
}
