import 'package:dio/dio.dart';
import 'package:mittens/core/errors/exceptions.dart';
import 'package:mittens/core/network/api_constants.dart';
import 'package:mittens/core/services/data_source_request_handler.dart';
import 'package:mittens/core/services/repo_request_handler.dart';

abstract class AuthRemoteDataSource {
  Future<String> login(String email, String password);

  Future<String> signup(String email, String password, String gender);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DataSourceRequestHandler requestHandler;
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.requestHandler, required this.dio});

  @override
  Future<String> login(String email, String password) {
    return requestHandler.handleDataSourceRequest<String>(() async {
      final response = await dio.post(
        'auth/login',
        data: {'email': email, 'password': password},
      );
      return response.data['accessToken'];
    });
  }

  @override
  Future<String> signup(String email, String password, String gender) {
    return requestHandler.handleDataSourceRequest<String>(() async {
      final response = await dio.post(
        'auth/register',
        data: {'email': email, 'password': password, 'gender': gender, 'name': ' '},
      );
      return response.data['accessToken'];
    });
  }
}
