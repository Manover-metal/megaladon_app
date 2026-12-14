import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/form/bin.dart';

void main() {
  test('БИН исполнителя необязателен: пустой валиден', () {
    expect(const BinFormModel.dirty('', false).isValid, isTrue);
    expect(const BinFormModel.dirty('123', false).error, BinValidationError.min);
  });
  test('БИН магазина обязателен', () {
    expect(const BinFormModel.dirty().error, BinValidationError.empty);
  });
}
