import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/profile/data/datasources/user_info_remote_data_source.dart';
import 'package:mittens/features/profile/data/models/user_info_model.dart';
import 'package:mittens/features/profile/domain/entities/user_info.dart';
import 'package:mittens/features/profile/domain/repositories/user_info_repository.dart';

class UserInfoRepositoryImpl implements UserInfoRepository {
  final UserInfoRemoteDataSource remoteDataSource;
  final RepoRequestHandler requestHandler;

  UserInfoRepositoryImpl({
    required this.remoteDataSource,
    required this.requestHandler,
  });

  @override
  Future<Either<Failure, UserInfo>> getUserInfo() {
    return requestHandler.handleRepoRequestWithAuthCheck<UserInfo>(() async {
      UserInfoModel userInfo = await remoteDataSource.getUserInfo();
      return userInfo.toEntity();
    });
  }

  @override
  Future<Either<Failure, Unit>> updateUserInfo(UserInfo userInfo) {
    return requestHandler.handleRepoRequestWithAuthCheck(() async {
      await remoteDataSource.updateUserInfo(UserInfoModel.fromEntity(userInfo));
      return unit;
    });
  }
}
