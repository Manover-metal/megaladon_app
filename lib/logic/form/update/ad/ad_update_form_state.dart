part of 'ad_update_form_cubit.dart';

enum AdUpdateForm { filled, loaded, error, success }

class AdUpdateFormState extends Equatable {
  const AdUpdateFormState(
      {this.status = false,
      this.description = const DescriptionFormModel.pure(),
      this.title = const TitleFormModel.pure(),
      this.category = const AdvertCategoryFormModel.pure(),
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
  final AdvertCategoryFormModel category;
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
        category,
        city,
        phone,
        countTry,
        media,
        error,
        formState
      ];

  AdUpdateFormState copyWith({
    bool? status,
    DescriptionFormModel? description,
    TitleFormModel? title,
    AdvertCategoryFormModel? category,
    CityFormModel? city,
    int? countTry,
    AdUpdateForm? state,
    PriceFormModel? price,
    PhoneFormModel? phone,
    EnumFormState? formState,
    List<PlatformFile>? media,
    ErrorModel? error,
  }) =>
      AdUpdateFormState(
          status: status ?? this.status,
          description: description ?? this.description,
          title: title ?? this.title,
          category: category ?? this.category,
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
