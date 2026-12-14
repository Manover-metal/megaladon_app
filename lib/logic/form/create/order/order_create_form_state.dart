part of 'order_create_form_cubit.dart';

class OrderCreateFormState extends Equatable {
  const OrderCreateFormState(
      {this.status = false,
      this.description = const DescriptionFormModel.pure(),
      this.title = const TitleFormModel.pure(),
      this.category = const OrderCategoryFormModel.pure(),
      this.city = const CityFormModel.pure(),
      this.priceMax = const PriceFormModel.pure(),
      this.executionDays = const ExecutionDaysFormModel.pure(),
      this.files = const [],
      this.countTry = 0,
      this.formState = EnumFormState.filled,
      this.error});
  final bool status;
  final DescriptionFormModel description;
  final TitleFormModel title;
  final PriceFormModel priceMax;
  final ExecutionDaysFormModel executionDays;
  final OrderCategoryFormModel category;
  final CityFormModel city;
  final int countTry;
  final EnumFormState formState;
  final List<PlatformFile> files;
  final ErrorModel? error;

  @override
  List<Object?> get props => [
        status,
        description,
        title,
        category,
        priceMax,
        executionDays,
        city,
        countTry,
        files,
        error,
        formState
      ];

  OrderCreateFormState copyWith(
          {bool? status,
          DescriptionFormModel? description,
          TitleFormModel? title,
          PriceFormModel? priceMax,
          ExecutionDaysFormModel? executionDays,
          OrderCategoryFormModel? category,
          CityFormModel? city,
          List<PlatformFile>? files,
          int? countTry,
          EnumFormState? formState,
          ErrorModel? error}) =>
      OrderCreateFormState(
          status: status ?? this.status,
          description: description ?? this.description,
          title: title ?? this.title,
          priceMax: priceMax ?? this.priceMax,
          executionDays: executionDays ?? this.executionDays,
          category: category ?? this.category,
          city: city ?? this.city,
          countTry: countTry ?? this.countTry,
          formState: formState ?? this.formState,
          files: files ?? this.files,
          error: formState == EnumFormState.fetch ||
                  formState == EnumFormState.success
              ? error // новая отправка или успех — старую ошибку не тащим
              : error ?? this.error);
}
