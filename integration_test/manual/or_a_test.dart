import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'ord.dart';

void main() {
  initBinding();
  final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000;

  testWidgets('OR create form', (t) async {
    await fresh(t, phone: '+77010000005');
    await openCreate(t);
    await shot(t, 'OR_form');
    texts(t, 'form');

    // OR03: пустой заголовок
    await cs(t, 'OR03', () async {
      await fillOrder(t, title: '', desc: 'описание', price: '1000', days: '3');
      await submit(t, 'Создать', 3);
      await shot(t, 'OR03');
      final e = has('Заголовок не заполнен');
      return e ? null : 'нет ошибки заголовка: ${allTexts(t).take(20)}';
    });

    // OR04: пробелы
    await cs(t, 'OR04', () async {
      await setF(t, tfs.at(0), '     ');
      await submit(t, 'Создать', 3);
      await shot(t, 'OR04');
      final still = has('Заголовок не заполнен') || find.text('Создание заказа').evaluate().isNotEmpty;
      return has('Заголовок не заполнен') ? null : 'ошибка не показана; на экране формы: $still';
    });

    // OR05: срок 0
    await cs(t, 'OR05', () async {
      await setF(t, tfs.at(0), 'QA-OR05 $ts');
      await setF(t, tfs.at(3), '0');
      await submit(t, 'Создать', 3);
      await shot(t, 'OR05');
      return has('Укажите срок исполнения в днях') ? null : 'нет ошибки срока: ${allTexts(t).take(20)}';
    });

    // OR06/OR07: новая форма без категории / без города
    await fresh(t, phone: '+77010000005');
    await openCreate(t);
    await cs(t, 'OR06', () async {
      await fillOrder(t, title: 'QA-OR06 $ts', desc: 'x', price: '1000', days: '3', cat: false);
      await submit(t, 'Создать', 3);
      await shot(t, 'OR06');
      return find.text('Выберите категорию').evaluate().length >= 2 ? null : 'нет ошибки категории: ${allTexts(t).take(20)}';
    });
    await fresh(t, phone: '+77010000005');
    await openCreate(t);
    await cs(t, 'OR07', () async {
      await fillOrder(t, title: 'QA-OR07 $ts', desc: 'x', price: '1000', days: '3', city: false);
      await submit(t, 'Создать', 3);
      await shot(t, 'OR07');
      return find.text('Выберите город').evaluate().length >= 2 ? null : 'нет ошибки города: ${allTexts(t).take(20)}';
    });

    // OR11: назад с заполненной формой
    await fresh(t, phone: '+77010000005');
    await openCreate(t);
    await cs(t, 'OR11', () async {
      await fillOrder(t, title: 'QA-OR11 $ts', desc: 'черновик', price: '1000', days: '3');
      await tapText(t, 'Отмена', 2);
      await shot(t, 'OR11');
      final closed = find.text('Создание заказа').evaluate().isEmpty;
      final dialog = find.byType(AlertDialog).evaluate().isNotEmpty;
      return (closed && !dialog) ? 'форма закрылась без подтверждения, данные потеряны' : (dialog ? null : 'форма осталась');
    });
  });
}

