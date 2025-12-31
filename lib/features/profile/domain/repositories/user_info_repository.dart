import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/profile/domain/entities/user_info.dart';

abstract class UserInfoRepository {
  Future<Either<Failure, UserInfo>> getUserInfo();
  Future<Either<Failure, Unit>> updateUserInfo(UserInfo userInfo);
}
