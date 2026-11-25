import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:megaladon/data/models/enum_form_state.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/models/service_model.dart';
import 'package:megaladon/data/repositories/service_repository.dart';
import 'package:megaladon/logic/form/update/service/service_update_form_cubit.dart';

part 'service_screen_details_state.dart';

class ServiceScreenDetailsCubit extends Cubit<ServiceScreenDetailsState> {
  ServiceScreenDetailsCubit(this._updateFormCubit,
      {ServiceRepository? repository})
      : _repository = repository ?? ServiceRepository(),
        super(ServiceScreenDetailsInitial()) {
    // Связь со страницей редактирования: при успешном обновлении
    // принудительно перезагружаем открытую деталку.
    _updateSub = _updateFormCubit.stream.listen(_onUpdateFormChanged);
  }
  final ServiceRepository _repository;
  final ServiceUpdateFormCubit _updateFormCubit;
  late final StreamSubscription<ServiceUpdateFormState> _updateSub;

  void _onUpdateFormChanged(ServiceUpdateFormState formState) {
    if (formState.formState == EnumFormState.success &&
        state is ServiceScreenDetailsSuccess) {
      fetch(
        id: (state as ServiceScreenDetailsSuccess).service.id,
        force: true,
      );
    }
  }

  Future<void> fetch({required int id, bool force = false}) async {
    if (!force &&
        state is ServiceScreenDetailsSuccess &&
        (state as ServiceScreenDetailsSuccess).service.id == id) {
      return;
    }
    emit(ServiceScreenDetailsLoader());
    return await _repository.info(id).then((value) {
      emit(ServiceScreenDetailsSuccess(service: value));
    }).catchError((Object error) {
      if (error is DioException) {
        emit(ServiceScreenDetailsError(ErrorModel.parseDio(error)));
      } else {
        emit(ServiceScreenDetailsError(ErrorModel.nothing));
      }
    });
  }

  @override
  Future<void> close() {
    _updateSub.cancel();
    return super.close();
  }
}
