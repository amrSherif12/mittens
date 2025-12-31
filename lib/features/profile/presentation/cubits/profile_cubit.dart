import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/auth/domain/repositories/auth_repository.dart';
import 'package:mittens/features/profile/domain/entities/user_info.dart';
import 'package:mittens/features/profile/domain/repositories/user_info_repository.dart';
import 'package:mittens/features/profile/domain/usecases/update_user_info.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final UserInfoRepository userInfoRepository;
  final UpdateUserInfoUseCase updateUserInfoUseCase;
  final AuthRepository authRepository;

  ProfileCubit({
    required this.updateUserInfoUseCase,
    required this.userInfoRepository,
    required this.authRepository,
  }) : super(ProfileLoading());

  void logout() {
    authRepository.logout();
  }

  Future<void> getUserInfo() async {
    emit(ProfileLoading());
    Either<Failure, UserInfo> response = await userInfoRepository.getUserInfo();
    response.fold(
      (failure) => emit(ProfileError(message: failure.message)),
      (userInfo) => emit(ProfileLoaded(userInfo: userInfo)),
    );
  }
}
