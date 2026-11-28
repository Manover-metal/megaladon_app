import 'package:flutter/material.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/form/field_style.dart';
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

  testWidgets('подпись секции — та же FieldLabel, что над полями',
      (tester) async {
    await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: FilterSectionLabel('Цена, ₸'))));
    expect(find.byType(FieldLabel), findsOneWidget);
    expect(find.text('ЦЕНА, ₸'), findsOneWidget);
  });

  testWidgets('без onReset и onApply нет ни «Сбросить», ни кнопки',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: FilterSheetScaffold(
          title: 'Создать',
          children: [Text('row')],
        ),
      ),
    ));
    expect(find.text('Создать'), findsOneWidget);
    expect(find.text('row'), findsOneWidget);
    expect(find.byType(TextButton), findsNothing);
    expect(find.byType(ElevatedButtonApp), findsNothing);
  });

  testWidgets('SheetTile внутри каркаса рисуется без предупреждения о Material',
      (tester) async {
    var tapped = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: FilterSheetScaffold(
          title: 'Меню',
          children: [
            SheetTile(
              icon: Icons.add,
              title: 'Пункт',
              onTap: () => tapped = true,
            ),
          ],
        ),
      ),
    ));
    await tester.tap(find.text('Пункт'));
    await tester.pump();
    expect(tapped, isTrue);
    // ListTile под цветным Container репортит FlutterError — тест бы упал.
    expect(tester.takeException(), isNull);
  });
}
