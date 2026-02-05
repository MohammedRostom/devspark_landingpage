part of 'cubit_cubit.dart';

@immutable
sealed class CubitState {}

final class CubitInitial extends CubitState {}

class HomeInitial extends CubitState {}

class HomeLoading extends CubitState {}

class HomeLoaded extends CubitState {
  final HomeDataModel homeData;
  HomeLoaded({required this.homeData});
}

class HomeError extends CubitState {
  final String message;
  HomeError({required this.message});
}
