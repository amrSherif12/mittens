import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/profile/domain/entities/user_info.dart';
import 'package:mittens/features/profile/domain/repositories/user_info_repository.dart';

class UpdateUserInfoUseCase {
  final UserInfoRepository repository;

  UpdateUserInfoUseCase(this.repository);

  Future<Either<Failure, Unit>> call(UserInfo userInfo) async {
    return await repository.updateUserInfo(userInfo);
  }
}
