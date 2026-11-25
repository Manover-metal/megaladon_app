import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/models/request/params/index/service_index_request_params.dart';
import 'package:megaladon/data/models/service_model.dart';
import 'package:megaladon/data/repositories/service_repository.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';

part 'service_screen_my_state.dart';

class ServiceScreenMyCubit extends Cubit<ServiceScreenMyState> {
  ServiceScreenMyCubit(this.authBloc, {ServiceRepository? repository})
      : _repository = repository ?? ServiceRepository(),
        super(const ServiceScreenMyState()) {
    _listenAuth(authBloc.state);
    authBloc.stream.listen(_listenAuth);
  }
  final ServiceRepository _repository;
  final AuthBloc authBloc;

  void _listenAuth(stateAuth) {
    if (stateAuth is AuthLoginState) {
      fetch();
    } else {
      emit(const ServiceScreenMyState());
    }
  }

  Future<void> fetch({ServiceIndexRequestParams? params}) async {
    if (state.status == ServiceScreenMyStatus.loading && state.error == null)
      return;

    var mainParams = params ?? state.params;
    emit(state.copyWith(
        status: ServiceScreenMyStatus.loading,
        error: null,
        services: state.services));

    return await _repository.indexMy(mainParams).then((value) {
      if (mainParams.startRow == 0) {
        emit(state.copyWith(
            services: value,
            params: mainParams,
            status: ServiceScreenMyStatus.success,
            stock: value.length < mainParams.rowsPerPage));
      } else {
        emit(state.copyWith(
            status: ServiceScreenMyStatus.success,
            services: [...state.services, ...value],
            params: mainParams,
            stock: value.length < mainParams.rowsPerPage));
      }
    }).catchError((Object error) {
      if (error is DioException) {
        emit(state.copyWith(
            status: ServiceScreenMyStatus.error,
            error: ErrorModel.parseDio(error)));
      } else {
        emit(state.copyWith(
            status: ServiceScreenMyStatus.error, error: ErrorModel.nothing));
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
