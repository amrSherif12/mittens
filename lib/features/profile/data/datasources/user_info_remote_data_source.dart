import 'package:dio/dio.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/profile/data/models/user_info_model.dart';

import '../../../../core/services/data_source_request_handler.dart';

abstract class UserInfoRemoteDataSource {
  Future<UserInfoModel> getUserInfo();
  Future<void> updateUserInfo(UserInfoModel userInfo);
}

class UserInfoRemoteDataSourceImpl implements UserInfoRemoteDataSource {
  final Dio dio;
  final DataSourceRequestHandler requestHandler;

  UserInfoRemoteDataSourceImpl({
    required this.dio,
    required this.requestHandler,
  });

  @override
  Future<UserInfoModel> getUserInfo() {
    return requestHandler.handleDataSourceRequest<UserInfoModel>(() async {
      final response = await dio.get('profile');
      response.data = response.data['user'];
      return UserInfoModel.fromJson(response.data);
    });
  }

  @override
  Future<void> updateUserInfo(UserInfoModel userInfo) {
    return requestHandler.handleDataSourceRequest(() async {
      await dio.patch('profile', data: userInfo.toJson());
    });
  }
}
