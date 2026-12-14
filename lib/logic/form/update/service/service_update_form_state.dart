part of 'service_update_form_cubit.dart';

class ServiceUpdateFormState extends Equatable {
  const ServiceUpdateFormState(
      {this.status = false,
      this.description = const DescriptionFormModel.pure(),
      this.title = const TitleFormModel.pure(),
      this.categories = const CategoriesFormModel.pure(),
      this.city = const CityFormModel.pure(),
      this.countTry = 0,
      this.price = const PriceFormModel.pure(false),
      this.phone = const PhoneFormModel.pure(),
      this.formState = EnumFormState.filled,
      this.media = const [],
      this.error});
  final bool status;
  final DescriptionFormModel description;
  final TitleFormModel title;
  final PriceFormModel price;
  final CategoriesFormModel categories;
  final CityFormModel city;
  final PhoneFormModel phone;
  final int countTry;
  final EnumFormState formState;
  final List<PlatformFile> media;
  final ErrorModel? error;

  @override
  List<Object?> get props => [
        status,
        description,
        price,
        title,
        categories,
        city,
        phone,
        countTry,
        media,
        error,
        formState
      ];

  ServiceUpdateFormState copyWith({
    bool? status,
    DescriptionFormModel? description,
    TitleFormModel? title,
    CategoriesFormModel? categories,
    CityFormModel? city,
    int? countTry,
    PriceFormModel? price,
    PhoneFormModel? phone,
    EnumFormState? formState,
    List<PlatformFile>? media,
    ErrorModel? error,
  }) =>
      ServiceUpdateFormState(
          status: status ?? this.status,
          description: description ?? this.description,
          title: title ?? this.title,
          categories: categories ?? this.categories,
          city: city ?? this.city,
          price: price ?? this.price,
          phone: phone ?? this.phone,
          countTry: countTry ?? this.countTry,
          formState: formState ?? this.formState,
          media: media ?? this.media,
          error: formState == EnumFormState.fetch ||
                  formState == EnumFormState.success
              ? error // новая отправка или успех — старую ошибку не тащим
              : error ?? this.error);
}
