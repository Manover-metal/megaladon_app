import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/utils/phone_format.dart';

void main() {
  test('казахстанский номер из 11 цифр разбивается на группы', () {
    expect(PhoneFormat.pretty('+77012345678'), '+7 701 234-56-78');
    expect(PhoneFormat.pretty('87012345678'), '+7 701 234-56-78');
    expect(PhoneFormat.pretty('+7 (701) 234 56 78'), '+7 701 234-56-78');
  });

  test('незнакомый формат остаётся как есть', () {
    expect(PhoneFormat.pretty('12345'), '12345');
    expect(PhoneFormat.pretty('+375291234567'), '+375291234567');
  });

  test('маска оставляет код и первые три цифры', () {
    expect(PhoneFormat.masked('+77012345678'), '+7 701 ··· ·· ··');
    expect(PhoneFormat.masked('12345'), '··· ·· ··');
  });
}
