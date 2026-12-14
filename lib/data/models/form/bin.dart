import 'package:formz/formz.dart';
import 'package:megaladon/data/models/form/localizable_error.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

enum BinValidationError implements LocalizableError {
  empty,
  min,
  max;

  @override
  String localize(AppLocalizations l10n) {
    switch (this) {
      case BinValidationError.empty:
        return l10n.form_error_bin_empty;
      case BinValidationError.min:
        return l10n.form_error_bin_min;
      case BinValidationError.max:
        return l10n.form_error_bin_max;
    }
  }
}

class BinFormModel extends FormzInput<String, BinValidationError> {
  const BinFormModel.pure([this.isRequired = true]) : super.pure('');
  const BinFormModel.dirty([super.value = '', this.isRequired = true])
      : super.dirty();

  /// Магазину БИН обязателен, исполнителю — нет (бэк: bin nullable).
  final bool isRequired;

  @override
  BinValidationError? validator(String value) {
    if (value.isEmpty) {
      return isRequired ? BinValidationError.empty : null;
    } else if (value.replaceAll(RegExp(r"\D"), "").length < 12) {
      // БИН/ИИН — только цифры.
      return BinValidationError.min;
    } else if (value.length >= 13) {
      return BinValidationError.max;
    }
    return null;
  }
}
