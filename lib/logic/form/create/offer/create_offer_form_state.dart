part of 'create_offer_form_cubit.dart';

class CreateOfferFormState extends Equatable {
  const CreateOfferFormState(
      {this.status = false,
      this.price = const PriceFormModel.pure(),
      this.description = const DescriptionFormModel.pure(),
      this.city = const CityFormModel.pure(),
      this.date = const DateOfferFormModel.pure(),
      this.countTry = 1,
      this.formState = EnumFormState.filled,
      this.error,
      this.offerId});
  final bool status;
  final PriceFormModel price;
  final DescriptionFormModel description;
  final CityFormModel city;
  final DateOfferFormModel date;
  final int countTry;
  final EnumFormState formState;
  final ErrorModel? error;
  final int? offerId;

  @override
  List<Object?> get props =>
      [status, price, description, city, countTry, error, offerId, formState];

  CreateOfferFormState copyWith(
          {bool? status,
          DescriptionFormModel? description,
          PriceFormModel? price,
          CityFormModel? city,
          int? countTry,
          DateOfferFormModel? date,
          EnumFormState? formState,
          ErrorModel? error,
          int? offerId}) =>
      CreateOfferFormState(
          status: status ?? this.status,
          description: description ?? this.description,
          price: price ?? this.price,
          city: city ?? this.city,
          countTry: countTry ?? this.countTry,
          date: date ?? this.date,
          formState: formState ?? this.formState,
          error: formState == EnumFormState.fetch ||
                  formState == EnumFormState.success
              ? error // новая отправка или успех — старую ошибку не тащим
              : error ?? this.error,
          offerId: offerId ?? this.offerId);
}
