import 'package:dio/dio.dart';

class ServiceUpdateRequestParams {
  ServiceUpdateRequestParams({
    required this.title,
    required this.description,
    required this.categoryId,
    required this.cityId,
    required this.additionalPhone,
    this.price,
    this.media = const [],
  });
  final String title;
  final String description;
  final int? price;
  final int categoryId;
  final int cityId;
  final String additionalPhone;
  final List<MultipartFile> media;

  FormData toData() {
    var data = FormData.fromMap({
      'title': title,
      'description': description,
      'price': price,
      'category_id': categoryId,
      'city_id': cityId,
      'additional_phone': additionalPhone,
    });
    for (final element in media) {
      data.files.add(MapEntry('files[]', element));
    }
    return data;
  }
}
