import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mc.dart';

// Запуск: см. sm15.sh (STAND=http://localhost:18081/api, прокси поднимается хостом после SHOT:SM15_off)
void main() {
  initBinding();
  testWidgets('SM15 network off', (t) async {
    await launch(t);
    await cs(t, 'SM15', () async {
      await settle(t, 4);
      await shot(t, 'SM15_off');
      final ts = texts(t, 'SM15off');
      final hadCards = find.textContaining('дн.').evaluate().isNotEmpty;
      await settle(t, 45); // хост поднимает прокси
      final retryBtn = find.text('Повторить').evaluate().isNotEmpty;
      print('RETRYBTN $retryBtn');
      // 1) pull-to-refresh
      if (find.byType(Scrollable).evaluate().isNotEmpty) {
        await t.fling(find.byType(Scrollable).first, const Offset(0, 500), 1000);
        await settle(t, 6);
      }
      final afterPull = find.textContaining('дн.').evaluate().isNotEmpty;
      print('AFTERPULL $afterPull');
      await shot(t, 'SM15_pull');
      // 2) иконка обновления в шапке
      await tapIcon(t, Icons.refresh, 8);
      await shot(t, 'SM15_on');
      final ts2 = texts(t, 'SM15on');
      final cards = find.textContaining('дн.').evaluate().isNotEmpty;
      return (!hadCards && cards) ? 'OK*: офлайн-тексты: ${ts.take(2)}; кнопки «Повторить»: $retryBtn; pull-to-refresh восстановил: $afterPull; иконка обновления восстановила' : 'cardsOff=$hadCards cardsOn=$cards off=${ts.take(8)} on=${ts2.take(6)}';
    });
  });
}
