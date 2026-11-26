import 'package:formz/formz.dart';
import 'package:megaladon/data/models/dictionary/category_model.dart';
import 'package:megaladon/data/models/form/localizable_error.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

enum CategoriesValidationError implements LocalizableError {
  empty;

  @override
  String localize(AppLocalizations l10n) {
    switch (this) {
      case CategoriesValidationError.empty:
        return l10n.form_error_categories_empty;
    }
  }
}

/// Набор конечных категорий: услуге нужна хотя бы одна.
class CategoriesFormModel
    extends FormzInput<List<CategoryModel>, CategoriesValidationError> {
  const CategoriesFormModel.pure() : super.pure(const []);
  const CategoriesFormModel.dirty([super.value = const []]) : super.dirty();

  @override
  CategoriesValidationError? validator(List<CategoryModel> value) =>
      value.isEmpty ? CategoriesValidationError.empty : null;
}
