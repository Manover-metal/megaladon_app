import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:megaladon/core/image/platform_file.dart';
import 'package:megaladon/data/models/dictionary/category_model.dart';
import 'package:megaladon/data/models/dictionary/city_model.dart';
import 'package:megaladon/data/models/enum_form_state.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/models/form/description.dart';
import 'package:megaladon/data/models/form/dictionary/categories.dart';
import 'package:megaladon/data/models/form/dictionary/city.dart';
import 'package:megaladon/data/models/form/phone.dart';
import 'package:megaladon/data/models/form/price.dart';
import 'package:megaladon/data/models/form/title.dart';
import 'package:megaladon/data/models/request/params/create/service_create_request_params.dart';
import 'package:megaladon/data/repositories/service_repository.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';

part 'service_create_form_state.dart';

class ServiceCreateFormCubit extends Cubit<ServiceCreateFormState> {
  ServiceCreateFormCubit(this.authBloc, {ServiceRepository? repository})
      : _repository = repository ?? ServiceRepository(),
        super(const ServiceCreateFormState());
  final ServiceRepository _repository;
  final AuthBloc authBloc;

  bool checkCreate({
    required String title,
    required String description,
    required int? price,
    required CityModel? city,
    required List<CategoryModel> categories,
    required String phone,
    required List<PlatformFile> media,
  }) {
    var titleForm = TitleFormModel.dirty(title);
    var priceForm = PriceFormModel.dirty(price, false);
    var descriptionForm = DescriptionFormModel.dirty(description);
    var cityForm = CityFormModel.dirty(city?.id);
    var categoriesForm = CategoriesFormModel.dirty(categories);
    var phoneForm = PhoneFormModel.dirty(phone, false);

    final status = Formz.validate([
      titleForm,
      descriptionForm,
      cityForm,
      categoriesForm,
      priceForm,
      phoneForm
    ]);

    var stateNew = state.copyWith(
        title: titleForm,
        description: descriptionForm,
        status: status,
        countTry: state.countTry + 1,
        city: cityForm,
        categories: categoriesForm,
        price: priceForm,
        phone: phoneForm,
        media: media);
    emit(stateNew);
    return stateNew.status;
  }

  Future<void> createFetch() async {
    if (state.formState == EnumFormState.fetch) return;
    emit(state.copyWith(formState: EnumFormState.fetch));

    var files = <MultipartFile>[];
    for (final file in state.media) {
      if (file.path != null) {
        files
            .add(await MultipartFile.fromFile(file.path!, filename: file.name));
      }
    }

    return _repository
        .create(ServiceCreateRequestParams(
            title: state.title.value,
            description: state.description.value,
            price: state.price.value,
            categoryIds: state.categories.value.map((c) => c.id).toList(),
            cityId: state.city.value!,
            additionalPhone: state.phone.value,
            media: files))
        .then((value) {
      emit(state.copyWith(formState: EnumFormState.success));
    }).catchError((Object error) {
      if (error is DioException) {
        emit(state.copyWith(
            formState: EnumFormState.error, error: ErrorModel.parseDio(error)));
      } else {
        emit(state.copyWith(
            formState: EnumFormState.error, error: ErrorModel.nothing));
      }
    });
  }
}
