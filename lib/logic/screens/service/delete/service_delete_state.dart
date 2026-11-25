part of 'service_delete_cubit.dart';

abstract class ServiceDeleteState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServiceDeleteInitial extends ServiceDeleteState {}

class ServiceDeleteLoading extends ServiceDeleteState {}

class ServiceDeleteSuccess extends ServiceDeleteState {}

class ServiceDeleteError extends ServiceDeleteState {
  ServiceDeleteError(this.error);
  final ErrorModel error;

  @override
  List<Object?> get props => [error];
}
