import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/models/request/params/index/service_index_request_params.dart';
import 'package:megaladon/data/models/service_model.dart';
import 'package:megaladon/data/repositories/service_repository.dart';

part 'service_screen_main_state.dart';

class ServiceScreenMainCubit extends Cubit<ServiceScreenMainState> {
  ServiceScreenMainCubit({ServiceRepository? repository})
      : _repository = repository ?? ServiceRepository(),
        super(const ServiceScreenMainState());
  final ServiceRepository _repository;

  Future<void> fetch({ServiceIndexRequestParams? params}) async {
    if (state.status == ServiceScreenMainStatus.loading && state.error == null)
      return;

    var mainParams = params ?? state.params;
    emit(state.copyWith(
      status: ServiceScreenMainStatus.loading,
      error: null,
      services: state.services,
      params: mainParams,
    ));

    return await _repository.index(mainParams).then((value) {
      if (mainParams.startRow == 0) {
        emit(state.copyWith(
            services: value,
            params: mainParams,
            status: ServiceScreenMainStatus.success,
            stock: value.length < mainParams.rowsPerPage));
      } else {
        emit(state.copyWith(
            status: ServiceScreenMainStatus.success,
            services: [...state.services, ...value],
            params: mainParams,
            stock: value.length < mainParams.rowsPerPage));
      }
    }).catchError((Object error) {
      if (error is DioException) {
        emit(state.copyWith(
            status: ServiceScreenMainStatus.error,
            error: ErrorModel.parseDio(error)));
      } else {
        emit(state.copyWith(
            status: ServiceScreenMainStatus.error, error: ErrorModel.nothing));
      }
    });
  }

  void changeParams(ServiceIndexRequestParams params) {
    emit(state.copyWith(params: params.copyWith(startRow: 0)));
  }

  /// Обновление списка: сбрасываем пагинацию на первую страницу (startRow → 0),
  /// сохраняя фильтры/сортировку. Иначе refresh после бесконечного скролла
  /// уходит в ветку дозагрузки в [fetch].
  Future<void> refresh() => fetch(params: state.params.copyWith(startRow: 0));
}
