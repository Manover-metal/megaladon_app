import 'package:dio/dio.dart';

class ServiceCreateRequestParams {
  ServiceCreateRequestParams(
      {required this.title,
      required this.description,
      required this.categoryIds,
      required this.cityId,
      required this.additionalPhone,
      required this.media,
      this.price});
  final String title;
  final String description;
  final int? price;
  final List<int> categoryIds;
  final int cityId;
  final String additionalPhone;
  final List<MultipartFile> media;

  FormData toData() {
    var data = FormData.fromMap({
      'title': title,
      'description': description,
      'price': price,
      'city_id': cityId,
      'additional_phone': additionalPhone,
    });
    for (final id in categoryIds) {
      data.fields.add(MapEntry('category_ids[]', '$id'));
    }
    for (final element in media) {
      data.files.add(MapEntry('files[]', element));
    }
    return data;
  }
}
