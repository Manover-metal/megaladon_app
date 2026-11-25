part of 'service_screen_details_cubit.dart';

abstract class ServiceScreenDetailsState extends Equatable {}

class ServiceScreenDetailsInitial extends ServiceScreenDetailsState {
  @override
  List<Object> get props => [];
}

class ServiceScreenDetailsLoader extends ServiceScreenDetailsState {
  @override
  List<Object> get props => [];
}

class ServiceScreenDetailsError extends ServiceScreenDetailsState {
  ServiceScreenDetailsError(this.error);
  final ErrorModel error;

  @override
  List<Object> get props => [error];
}

class ServiceScreenDetailsSuccess extends ServiceScreenDetailsState {
  ServiceScreenDetailsSuccess({required this.service});
  final ServiceModel service;

  @override
  List<Object?> get props => [service];
}
