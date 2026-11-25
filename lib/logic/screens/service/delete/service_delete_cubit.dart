import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/repositories/service_repository.dart';

part 'service_delete_state.dart';

class ServiceDeleteCubit extends Cubit<ServiceDeleteState> {
  ServiceDeleteCubit({ServiceRepository? repository})
      : _repository = repository ?? ServiceRepository(),
        super(ServiceDeleteInitial());

  final ServiceRepository _repository;

  Future<void> delete(int id) async {
    if (state is ServiceDeleteLoading) return;

    emit(ServiceDeleteLoading());

    await _repository.delete(id).then((_) {
      emit(ServiceDeleteSuccess());
    }).catchError((Object error) {
      if (error is DioException) {
        emit(ServiceDeleteError(ErrorModel.parseDio(error)));
      } else {
        emit(ServiceDeleteError(ErrorModel.nothing));
      }
    });
  }
}
