import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/dictionary/moderation_status.dart';
import 'package:megaladon/data/models/request/market_index_sort.dart';

void main() {
  test('статус модерации парсится из числа и строки', () {
    expect(ModerationStatus.parse(1), ModerationStatus.moderate);
    expect(ModerationStatus.parse('3'), ModerationStatus.rejected);
    expect(ModerationStatus.parse(null), ModerationStatus.active);
  });

  test('сортировка знает имена API', () {
    expect(MarketIndexSort.priceAsc.apiName, 'price_asc');
  });
}
