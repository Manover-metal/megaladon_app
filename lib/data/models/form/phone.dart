import 'package:formz/formz.dart';
import 'package:megaladon/data/models/form/localizable_error.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

enum PhoneValidationError implements LocalizableError {
  empty,
  invalid;

  @override
  String localize(AppLocalizations l10n) {
    switch (this) {
      case PhoneValidationError.empty:
        return l10n.form_error_phone_empty;
      case PhoneValidationError.invalid:
        return l10n.form_error_phone_invalid;
    }
  }
}

class PhoneFormModel extends FormzInput<String, PhoneValidationError> {
  const PhoneFormModel.pure([this.isRequired = true]) : super.pure('');
  const PhoneFormModel.dirty([super.value = '', this.isRequired = true])
      : super.dirty();
  final bool isRequired;

  @override
  PhoneValidationError? validator(String value) {
    // Маска '+7 (###) ###-##-##': полный номер — 11 цифр, одинокое «+7» = пусто.
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length <= 1) {
      return isRequired ? PhoneValidationError.empty : null;
    }
    if (digits.length != 11 || !'78'.contains(digits[0])) {
      return PhoneValidationError.invalid;
    }
    return null;
  }
}
