import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/data/models/form/bin.dart';
import 'package:megaladon/data/models/form/date_offer.dart';
import 'package:megaladon/data/models/form/description.dart';
import 'package:megaladon/data/models/form/email.dart';
import 'package:megaladon/data/models/form/execution_days.dart';
import 'package:megaladon/data/models/form/expired_at.dart';
import 'package:megaladon/data/models/form/localizable_error.dart';
import 'package:megaladon/data/models/form/name.dart';
import 'package:megaladon/data/models/form/password.dart';
import 'package:megaladon/data/models/form/password_confirmation.dart';
import 'package:megaladon/data/models/form/phone.dart';
import 'package:megaladon/data/models/form/pincode.dart';
import 'package:megaladon/data/models/form/price.dart';
import 'package:megaladon/data/models/form/title.dart';
import 'package:megaladon/generated/l10n/app_localizations_ru.dart';

void main() {
  final l10n = AppLocalizationsRu();

  group('Email', () {
    test('pure пустой: нет ошибки в отображении, но невалиден', () {
      const e = EmailFormModel.pure();
      expect(e.isPure, isTrue);
      expect(e.isValid, isFalse);
      expect(e.displayError, isNull);
    });
    test('dirty пустой → empty', () {
      expect(const EmailFormModel.dirty().error, EmailValidationError.empty);
      expect(const EmailFormModel.dirty().displayError, EmailValidationError.empty);
    });
    for (final v in ['user.name+tag@mail.example.com']) {
      test('валидный $v', () {
        expect(EmailFormModel.dirty(v).isValid, isTrue);
      });
    }
    for (final v in ['abc', 'abc@', '@mail.ru']) {
      test('невалидный "$v" → notEmail', () {
        expect(EmailFormModel.dirty(v).error, EmailValidationError.notEmail);
      });
    }
    test('мусор после домена не принимается', () {
      expect(const EmailFormModel.dirty('a@b.kz мусор').isValid, isFalse);
    });
    test('локализация ошибок', () {
      expect(EmailValidationError.empty.localize(l10n), l10n.form_error_email_empty);
      expect(EmailValidationError.notEmail.localize(l10n), l10n.form_error_email_invalid);
    });
  });

  group('Phone', () {
    test('pure обязательный: невалиден, displayError null', () {
      const p = PhoneFormModel.pure();
      expect(p.isPure, isTrue);
      expect(p.isValid, isFalse);
      expect(p.displayError, isNull);
    });
    test('dirty пустой обязательный → empty', () {
      expect(const PhoneFormModel.dirty().error, PhoneValidationError.empty);
    });
    test('необязательный пустой валиден', () {
      expect(const PhoneFormModel.dirty('', false).isValid, isTrue);
    });
    test('полный номер +7 и 10 цифр валиден', () {
      expect(const PhoneFormModel.dirty('+77011234567').isValid, isTrue);
    });
    test('слишком короткий номер невалиден', () {
      expect(const PhoneFormModel.dirty('+7701').isValid, isFalse);
    });
    test('номер без +7 невалиден', () {
      expect(const PhoneFormModel.dirty('12345').isValid, isFalse);
    });
    test('локализация', () {
      expect(PhoneValidationError.empty.localize(l10n), l10n.form_error_phone_empty);
    });
  });

  group('Password', () {
    test('pure невалиден без ошибки показа', () {
      const p = PasswordFormModel.pure();
      expect(p.isValid, isFalse);
      expect(p.displayError, isNull);
    });
    test('пустой → empty', () {
      expect(const PasswordFormModel.dirty().error, PasswordValidationError.empty);
    });
    test('7 символов → min', () {
      expect(const PasswordFormModel.dirty('1234567').error, PasswordValidationError.min);
    });
    test('8 символов валиден (граница)', () {
      expect(const PasswordFormModel.dirty('12345678').isValid, isTrue);
    });
    test('1 символ → min', () {
      expect(const PasswordFormModel.dirty('a').error, PasswordValidationError.min);
    });
    test('длинный пароль валиден', () {
      expect(PasswordFormModel.dirty('a' * 200).isValid, isTrue);
    });
    test('пробелы в пароле — обычные символы', () {
      // Пароль не trim-ится намеренно: пробел допустим.
      expect(const PasswordFormModel.dirty('        ').isValid, isTrue);
    });
    test('локализация', () {
      expect(PasswordValidationError.empty.localize(l10n), l10n.form_error_password_empty);
      expect(PasswordValidationError.min.localize(l10n), l10n.form_error_password_min);
    });
  });

  group('PasswordConfirmation', () {
    test('совпадает → валиден', () {
      expect(const PasswordConfirmationFormModel.dirty('secret123', 'secret123').isValid, isTrue);
    });
    test('не совпадает → notMatch', () {
      expect(const PasswordConfirmationFormModel.dirty('secret123', 'secret124').error,
          PasswordConfirmationValidationError.notMatch);
    });
    test('регистр важен', () {
      expect(const PasswordConfirmationFormModel.dirty('Abc', 'abc').isValid, isFalse);
    });
    test('пустое подтверждение при непустом пароле → notMatch', () {
      expect(const PasswordConfirmationFormModel.dirty('secret123').error,
          PasswordConfirmationValidationError.notMatch);
    });
    test('pure: isPure и displayError null даже при расхождении', () {
      const c = PasswordConfirmationFormModel.pure('secret123');
      expect(c.isPure, isTrue);
      expect(c.displayError, isNull);
      expect(c.password, 'secret123');
    });
    test('локализация', () {
      expect(PasswordConfirmationValidationError.notMatch.localize(l10n),
          l10n.form_error_password_confirmation_not_match);
    });
  });

  group('Name / Title', () {
    test('Name pure', () {
      const n = NameFormModel.pure();
      expect(n.isPure, isTrue);
      expect(n.displayError, isNull);
    });
    test('Name пустой → empty', () {
      expect(const NameFormModel.dirty().error, NameValidationError.empty);
    });
    test('Name непустой валиден', () {
      expect(const NameFormModel.dirty('Алия').isValid, isTrue);
    });
    test('Name из пробелов невалиден', () {
      expect(const NameFormModel.dirty('   ').isValid, isFalse);
    });
    test('Title pure невалиден', () {
      const t = TitleFormModel.pure();
      expect(t.isValid, isFalse);
      expect(t.displayError, isNull);
    });
    test('Title пустой → empty', () {
      expect(const TitleFormModel.dirty().error, TitleValidationError.empty);
    });
    test('Title один символ валиден', () {
      expect(const TitleFormModel.dirty('a').isValid, isTrue);
    });
    test('Title из пробелов невалиден', () {
      expect(const TitleFormModel.dirty('   ').isValid, isFalse);
    });
    test('локализация Name/Title', () {
      expect(NameValidationError.empty.localize(l10n), l10n.form_error_name_empty);
      expect(TitleValidationError.empty.localize(l10n), l10n.form_error_title_empty);
    });
  });

  group('Description', () {
    test('пустое валидно (необязательное)', () {
      expect(const DescriptionFormModel.dirty().isValid, isTrue);
      expect(const DescriptionFormModel.pure().isValid, isTrue);
    });
    test('1000 символов валидно (граница)', () {
      expect(DescriptionFormModel.dirty('a' * 1000).isValid, isTrue);
    });
    test('1001 символ → limit', () {
      expect(DescriptionFormModel.dirty('a' * 1001).error, DescriptionValidationError.limit);
    });
    test('локализация', () {
      expect(DescriptionValidationError.limit.localize(l10n), l10n.form_error_description_limit);
    });
  });

  group('Price', () {
    test('pure обязательная: невалидна', () {
      expect(const PriceFormModel.pure().isValid, isFalse);
    });
    test('dirty null обязательная → empty', () {
      expect(const PriceFormModel.dirty().error, PriceValidationError.empty);
    });
    test('необязательная: null валиден (договорная)', () {
      expect(const PriceFormModel.dirty(null, false).isValid, isTrue);
      expect(const PriceFormModel.pure(false).isValid, isTrue);
    });
    test('положительная цена валидна', () {
      expect(const PriceFormModel.dirty(1500).isValid, isTrue);
    });
    test('цена 0 допустима — показывается как договорная', () {
      // Поле только цифровое; 0 скрывается в карточке (OrderModel._priceText).
      expect(const PriceFormModel.dirty(0).isValid, isTrue);
    });
    test('локализация', () {
      expect(PriceValidationError.empty.localize(l10n), l10n.form_error_price_empty);
    });
  });

  group('BIN', () {
    test('pure невалиден', () {
      expect(const BinFormModel.pure().isValid, isFalse);
      expect(const BinFormModel.pure().displayError, isNull);
    });
    test('пустой → empty', () {
      expect(const BinFormModel.dirty().error, BinValidationError.empty);
    });
    test('11 цифр → min', () {
      expect(BinFormModel.dirty('1' * 11).error, BinValidationError.min);
    });
    test('12 цифр валиден', () {
      expect(BinFormModel.dirty('1' * 12).isValid, isTrue);
    });
    test('13 цифр → max', () {
      expect(BinFormModel.dirty('1' * 13).error, BinValidationError.max);
    });
    test('12 символов с буквами невалиден', () {
      expect(const BinFormModel.dirty('abcdefghijkl').isValid, isFalse);
    });
    test('локализация', () {
      expect(BinValidationError.empty.localize(l10n), l10n.form_error_bin_empty);
      expect(BinValidationError.min.localize(l10n), l10n.form_error_bin_min);
      expect(BinValidationError.max.localize(l10n), l10n.form_error_bin_max);
    });
  });

  group('Pincode', () {
    test('пустой → empty', () {
      expect(const PincodeFormModel.dirty().error, PincodeValidationError.empty);
    });
    test('5 цифр → min, 6 валиден', () {
      expect(const PincodeFormModel.dirty('12345').error, PincodeValidationError.min);
      expect(const PincodeFormModel.dirty('123456').isValid, isTrue);
    });
    test('6 цифр принимается (поле PinCodeTextField length: 6)', () {
      expect(const PincodeFormModel.dirty('123456').isValid, isTrue);
    });
    test('локализация', () {
      expect(PincodeValidationError.empty.localize(l10n), l10n.form_error_pincode_empty);
      expect(PincodeValidationError.min.localize(l10n), l10n.form_error_pincode_min);
    });
  });

  group('ExecutionDays / DateOffer / ExpiredAt', () {
    test('ExecutionDays пустой → empty, значение валидно', () {
      expect(const ExecutionDaysFormModel.dirty().error, ExecutionDaysValidationError.empty);
      expect(const ExecutionDaysFormModel.dirty('3').isValid, isTrue);
      expect(const ExecutionDaysFormModel.pure().displayError, isNull);
    });
    test('ExecutionDays "0" невалиден', () {
      expect(const ExecutionDaysFormModel.dirty('0').isValid, isFalse);
    });
    test('DateOffer пустой → empty, значение валидно', () {
      expect(const DateOfferFormModel.dirty().error, DateOfferValidationError.empty);
      expect(const DateOfferFormModel.dirty('2026-12-31').isValid, isTrue);
      expect(const DateOfferFormModel.pure().isValid, isFalse);
    });
    test('ExpiredAt пустой → empty, значение валидно', () {
      expect(const ExpiredAtFormModel.dirty().error, ExpiredAtValidationError.empty);
      expect(const ExpiredAtFormModel.dirty('2026-12-31').isValid, isTrue);
      expect(const ExpiredAtFormModel.pure().isValid, isFalse);
    });
    test('локализация', () {
      expect(ExecutionDaysValidationError.empty.localize(l10n), l10n.form_error_execution_days_empty);
      expect(DateOfferValidationError.empty.localize(l10n), l10n.form_error_date_offer_empty);
      expect(ExpiredAtValidationError.empty.localize(l10n), l10n.form_error_expired_at_empty);
    });
  });

  group('LocalizableError', () {
    test('все enum-ошибки реализуют LocalizableError и дают непустую строку', () {
      final all = <LocalizableError>[
        ...EmailValidationError.values,
        ...PhoneValidationError.values,
        ...PasswordValidationError.values,
        ...PasswordConfirmationValidationError.values,
        ...NameValidationError.values,
        ...TitleValidationError.values,
        ...DescriptionValidationError.values,
        ...PriceValidationError.values,
        ...BinValidationError.values,
        ...PincodeValidationError.values,
        ...ExecutionDaysValidationError.values,
        ...DateOfferValidationError.values,
        ...ExpiredAtValidationError.values,
      ];
      for (final e in all) {
        expect(e.localize(l10n), isNotEmpty, reason: '$e');
      }
    });
  });
}
