import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/data/models/request/params/create/service_create_request_params.dart';
import 'package:megaladon/data/models/request/params/index/service_index_request_params.dart';
import 'package:megaladon/data/models/request/params/update/service_update_request_params.dart';
import 'package:megaladon/data/models/service_model.dart';

/// Услуги: `/services`.
class ServiceRepository {
  Future<List<ServiceModel>> index(ServiceIndexRequestParams params) =>
      ApiService
          .I
          .get<dynamic>('/services', queryParameters: params.toData())
          .then((value) =>
              ServiceModel.listFromJson(value.data['list'] as List<dynamic>));

  Future<List<ServiceModel>> indexMy(ServiceIndexRequestParams params) =>
      ApiService.I
          .get<dynamic>('/services/my', queryParameters: params.toData())
          .then((value) =>
              ServiceModel.listFromJson(value.data['list'] as List<dynamic>));

  Future<ServiceModel> info(int id) =>
      ApiService.I.get<dynamic>('/services/$id').then((value) =>
          ServiceModel.fromJson(value.data['service'] as Map<String, dynamic>));

  Future<dynamic> create(ServiceCreateRequestParams params) => ApiService.I
      .post<dynamic>('/services', data: params.toData())
      .then((value) => value.data);

  Future<dynamic> update(int id, ServiceUpdateRequestParams params) =>
      ApiService.I
          .post<dynamic>('/services/$id/update', data: params.toData())
          .then((value) => value.data);

  Future<dynamic> delete(int id) => ApiService.I
      .delete<dynamic>('/services/$id/delete')
      .then((value) => value.data);
}
