part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

final class HomeLoading extends HomeState {}

final class HomeLoaded extends HomeState {
  final HomeProducts homeProducts;

  const HomeLoaded({required this.homeProducts});

  @override
  List<Object?> get props => [homeProducts];
}

final class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}
