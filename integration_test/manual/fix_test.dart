import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mk.dart';

Finder stable(Finder f) => find.byWidget(f.evaluate().first.widget);

void main() {
  initBinding();
  testWidgets('AD13 / SV09 fixed', (t) async {
    await fresh(t);
    await toMarket(t);
    await cs(t, 'SV09', () async {
      await tapFilter(t);
      final from = stable(find.byType(TextField).at(find.byType(TextField).evaluate().length - 2));
      await setF(t, from, '25000');
      await tapText(t, 'Применить', 3);
      await shot(t, 'SV09');
      final tt = allTexts(t).where((s) => s.startsWith('QA-SV')).toList();
      // ignore: avoid_print
      print('SV09 price>=25000: $tt');
      return tt.length == 2 && seen(t, 'QA-SV 18') && seen(t, 'QA-SV 17') ? null : 'фильтр «от 25000»: $tt';
    });

    await fresh(t);
    await toMarket(t, ads: true);
    await cs(t, 'AD13', () async {
      await tapFilter(t);
      await tap(t, find.text('Все').first, 1.5);
      await waitFor(t, find.text('Товары металлообработки'), 8);
      await tapText(t, 'Товары металлообработки', 1);
      await tapText(t, 'Металлопрокат', 1);
      await tapText(t, 'Арматура', 0.8);
      await tap(t, find.byType(ElevatedButton).last, 1.5);
      await tapText(t, 'Применить', 3);
      await shot(t, 'AD13');
      final tt = allTexts(t).where((s) => s.startsWith('QA-AD')).toList();
      // ignore: avoid_print
      print('AD13: $tt');
      final bad = allTexts(t).where((s) => s == 'Листовой металл' || s == 'Металлические трубы').toList();
      if (tt.isEmpty) return 'пусто';
      return bad.isEmpty && !seen(t, 'QA-AD 21') ? null : 'в ленте другие категории: $bad';
    });
  });
}
