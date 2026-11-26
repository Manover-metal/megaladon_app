import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/dictionary/moderation_status.dart';
import 'package:megaladon/data/models/service_model.dart';

Map<String, dynamic> _json(Map<String, dynamic> extra) =>
    {'id': 1, 'title': 'Токарные работы', 'description': 'Описание', ...extra};

void main() {
  test('цена форматируется, нулевая и отсутствующая — пусто', () {
    expect(ServiceModel.fromJson(_json({'price': 20000})).priceFormatted,
        '20\u00A0000');
    expect(ServiceModel.fromJson(_json({'price': 0})).priceFormatted, isNull);
    expect(ServiceModel.fromJson(_json({})).priceFormatted, isNull);
  });

  test('категории парсятся списком', () {
    final s = ServiceModel.fromJson(_json({
      'categories': [
        {'id': 1, 'name': 'Лазерная резка'},
        {'id': 2, 'name': 'Гибка'},
      ],
    }));
    expect(s.categories.map((c) => c.name), ['Лазерная резка', 'Гибка']);
  });

  test('без категорий, города и медиа модель собирается', () {
    final s = ServiceModel.fromJson(
        _json({'status': 1, 'categories': null, 'media': null}));
    expect(s.categories, isEmpty);
    expect(s.media, isEmpty);
    expect(s.status, ModerationStatus.moderate);
  });
}
