part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileLoading extends ProfileState {}

final class ProfileLoaded extends ProfileState {
  final UserInfo userInfo;

  ProfileLoaded({required this.userInfo});
}

final class ProfileError extends ProfileState {
  final String message;

  ProfileError({required this.message});
}
