import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/data/models/dictionary/category_model.dart';
import 'package:megaladon/data/models/dictionary/city_model.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/form/create/service/service_create_form_cubit.dart';
import 'package:megaladon/logic/form/update/service/service_update_form_cubit.dart';

void main() {
  // AuthBloc в конструкторе подписывается на ApiService.auth.
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    dotenv.loadFromString(isOptional: true, mergeWith: {'BASE_URL': 'https://example.test/api'});
    ApiService.initialize();
  });

  final city = CityModel(id: 1, name: 'Алматы');
  final category = CategoryModel(id: 2, name: 'Токарные работы');

  bool checkCreate(
          {required int? price,
          String title = 'Токарные работы',
          List<CategoryModel>? categories}) =>
      ServiceCreateFormCubit(AuthBloc()).checkCreate(
        title: title,
        description: 'Описание',
        price: price,
        city: city,
        categories: categories ?? [category],
        phone: '',
        media: const [],
      );

  bool checkUpdate({required int? price}) =>
      ServiceUpdateFormCubit(AuthBloc()).checkUpdate(
        title: 'Токарные работы',
        description: 'Описание',
        price: price,
        city: city,
        categories: [category],
        phone: '',
        media: const [],
      );

  test('создание услуги проходит без цены', () {
    expect(checkCreate(price: null), isTrue);
  });

  test('создание услуги проходит с ценой', () {
    expect(checkCreate(price: 20000), isTrue);
  });

  test('остальные поля остаются обязательными', () {
    expect(checkCreate(price: null, title: ''), isFalse);
  });

  test('без категорий услуга не проходит, с двумя — проходит', () {
    expect(checkCreate(price: null, categories: const []), isFalse);
    expect(
        checkCreate(price: null, categories: [
          category,
          CategoryModel(id: 3, name: 'Гибка'),
        ]),
        isTrue);
  });

  test('редактирование услуги проходит без цены', () {
    expect(checkUpdate(price: null), isTrue);
  });
}
