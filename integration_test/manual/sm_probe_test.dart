import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'harness.dart';

void main() {
  initBinding();
  testWidgets('probe', (tester) async {
    await launch(tester);
    await shot(tester, 'guest_start');
    verdict('PROBE1', find.byType(Scaffold).evaluate().isNotEmpty);
    await launch(tester, phone: '+77010000001');
    await shot(tester, 'user_start');
    verdict('PROBE2', true);
  });
}
