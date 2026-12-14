import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'mk.dart';

final ts = DateTime.now().millisecondsSinceEpoch ~/ 1000;
const alfa = 'QA-ST Альфа Астана';

Future<void> openStore(WidgetTester t, String name) async {
  await toStores(t);
  await tap(t, find.textContaining(name), 3);
}

Future<void> rate(WidgetTester t, String comment) async {
  await tapText(t, 'Оценить', 2);
  final stars = find.byIcon(Icons.star_rate_rounded);
  await tap(t, stars.at(stars.evaluate().length - 2), 0.5); // 4-я звезда в шторке
  await setF(t, tfs.last, comment);
  await shot(t, 'rate_form');
  await tapText(t, 'Отправить', 1.2);
}

void main() {
  initBinding();

  testWidgets('ST guest', (t) async {
    await fresh(t);
    await cs(t, 'ST02', () async {
      await openStore(t, alfa);
      await shot(t, 'ST02');
      texts(t, 'ST02');
      final okBasic = seen(t, alfa) && seen(t, 'Астана, ул. Альфа 1') && seen(t, 'alfa@qa.kz');
      final advBlock = seen(t, 'QA-AD') || seen(t, 'Объявления');
      if (!okBasic) return 'нет базовых данных/контактов';
      return advBlock ? null : 'нет блока объявлений магазина (описание и контакты есть) — у магазина 22 активных объявления';
    });
    await cs(t, 'ST10', () async {
      final has_ = has('Оценить');
      await shot(t, 'ST10');
      return !has_ ? 'OK: гостю кнопка «Оценить» просто скрыта, редиректа на вход нет' : 'кнопка есть у гостя';
    });
    await fresh(t);
    await cs(t, 'ST09', () async {
      await toStores(t);
      await tapFilter(t);
      await shot(t, 'ST09f');
      await tap(t, find.text('Все').first, 1.5);
      await setF(t, tfs.first, 'Алматы');
      await tap(t, find.descendant(of: find.byType(ListTile), matching: find.text('Алматы')), 0.5);
      await tapText(t, 'Выбрать', 1.5);
      await tapText(t, 'Применить', 3);
      await shot(t, 'ST09');
      texts(t, 'ST09');
      final r = seen(t, 'QA-ST Бета') && !seen(t, 'QA-ST Альфа');
      return r ? 'OK: фильтр по городу работает; фильтра по типу в UI нет (только город/название/рейтинг/сортировка)' : 'фильтр по городу не сработал';
    });
  });

  testWidgets('ST rating', (t) async {
    // ST04: владелец
    await fresh(t, phone: '+77093010002');
    await cs(t, 'ST04', () async {
      await openStore(t, alfa);
      final btn = has('Оценить');
      await shot(t, 'ST04a');
      if (!btn) return null;
      await rate(t, 'сам себе');
      await shot(t, 'ST04');
      return 'кнопка «Оценить» доступна владельцу (бэкенд отвечает 406); результат см. скриншот ST04';
    });

    await fresh(t, phone: '+77010000010');
    await cs(t, 'ST03', () async {
      await openStore(t, alfa);
      await rate(t, 'QA отзыв $ts');
      await shot(t, 'ST03');
      await settle(t, 3);
      await shot(t, 'ST03b');
      texts(t, 'ST03');
      return null;
    });
    await cs(t, 'ST03r', () async {
      await fresh(t, phone: '+77010000010');
      await openStore(t, alfa);
      await shot(t, 'ST03c');
      texts(t, 'ST03c');
      return seen(t, 'QA отзыв $ts') && !seen(t, 'Нет оценок') ? null : 'отзыв/рейтинг не отображаются в деталях';
    });
    await cs(t, 'ST05', () async {
      await rate(t, 'повтор $ts');
      await shot(t, 'ST05');
      return null;
    });
    await cs(t, 'ST06', () async {
      await fresh(t);
      await openStore(t, alfa);
      await shot(t, 'ST06');
      texts(t, 'ST06');
      return seen(t, 'QA отзыв $ts') && !seen(t, 'повтор $ts') ? null : 'список отзывов некорректен';
    });
  });

  testWidgets('ST owner', (t) async {
    await fresh(t, phone: '+77093010002');
    await cs(t, 'ST07', () async {
      await tap(t, find.text('Профиль').last, 2.5);
      await tapText(t, 'Магазин', 1.5);
      await shot(t, 'ST07a');
      await tapText(t, 'Отзывы магазина', 3);
      await shot(t, 'ST07');
      texts(t, 'ST07');
      return seen(t, 'QA отзыв $ts') ? null : 'полученный отзыв не виден';
    });
    await fresh(t, phone: '+77093022965');
    await cs(t, 'ST08', () async {
      await tap(t, find.text('Профиль').last, 2.5);
      await tapText(t, 'Магазин', 1.5);
      await shot(t, 'ST08a');
      texts(t, 'ST08a');
      await tapText(t, 'Изменить металопрокат', 3);
      await shot(t, 'ST08b');
      await setF(t, tfs.at(0), 'QA-ST Гамма-2 $ts');
      await setF(t, tfs.at(1), 'Астана, ул. Новая 9');
      await submit(t, 'Сохранить', 5);
      await shot(t, 'ST08c');
      await tapText(t, 'Магазин', 1.5);
      await shot(t, 'ST08d');
      texts(t, 'ST08d');
      final inProfile = seen(t, 'QA-ST Гамма-2 $ts') && seen(t, 'ул. Новая 9');
      await toStores(t);
      await shot(t, 'ST08e');
      final inList = seen(t, 'Гамма-2 $ts');
      return inProfile && inList ? null : 'не сохранилось: профиль=$inProfile список=$inList';
    });
  });
}
