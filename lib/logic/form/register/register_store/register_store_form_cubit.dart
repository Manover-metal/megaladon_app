import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:megaladon/data/models/contact_model.dart';
import 'package:megaladon/data/models/dictionary/city_model.dart';
import 'package:megaladon/data/models/dictionary/company_type_model.dart';
import 'package:megaladon/data/models/form/bin.dart';
import 'package:megaladon/data/models/form/dictionary/city.dart';
import 'package:megaladon/data/models/form/dictionary/company_type.dart';
import 'package:megaladon/data/models/form/dictionary/multy_contact_model.dart';
import 'package:megaladon/data/models/form/name.dart';

part 'register_store_form_state.dart';

class RegisterStoreFormCubit extends Cubit<RegisterStoreFormState> {
  RegisterStoreFormCubit() : super(const RegisterStoreFormState());

  bool checkRegisterForm({
    required String name,
    required String fullAddress,
    required String bin,
    required CityModel? city,
    // Тип магазина бэкенд не хранит (колонку type_id удалили в 2023) —
    // поле убрано из формы, параметр оставлен для совместимости.
    CompanyTypeModel? type,
    required List<ContactModel> contacts,
  }) {
    var nameForm = NameFormModel.dirty(name);
    var binForm = BinFormModel.dirty(bin);
    var cityForm = CityFormModel.dirty(city?.id);
    var contactsForm = MultiContactFormModel.dirty(contacts);

    var status =
        Formz.validate([nameForm, binForm, cityForm, contactsForm]);

    var stateNew = state.copyWith(
        name: nameForm,
        bin: binForm,
        city: cityForm,
        contacts: contactsForm,
        status: status,
        countTry: state.countTry + 1);

    emit(stateNew);

    return stateNew.status;
  }
}
