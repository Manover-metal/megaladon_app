import 'package:formz/formz.dart';
import 'package:megaladon/data/models/form/localizable_error.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

enum DescriptionValidationError implements LocalizableError {
  limit;

  @override
  String localize(AppLocalizations l10n) => l10n.form_error_description_limit;
}

/// Описание заказа, услуги, объявления или отклика. Заполнять не
/// обязательно: пустое значение проходит, действует только лимит длины.
class DescriptionFormModel
    extends FormzInput<String, DescriptionValidationError> {
  const DescriptionFormModel.pure() : super.pure('');
  const DescriptionFormModel.dirty([super.value = '']) : super.dirty();

  @override
  DescriptionValidationError? validator(String value) =>
      value.length > 1000 ? DescriptionValidationError.limit : null;
}
