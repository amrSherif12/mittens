import 'package:dio/dio.dart';
import 'package:mittens/core/network/interceptors/auth_interceptor.dart';
import 'package:mittens/core/network/interceptors/camel_to_snake_interceptor.dart';
import 'package:mittens/core/network/interceptors/network_logger_interceptor.dart';
import 'package:mittens/core/network/interceptors/snake_to_camel_interceptor.dart';
import 'package:mittens/features/auth/domain/repositories/token_repository.dart';

import 'api_constants.dart';

Dio createDio(TokenRepository tokenRepository) {
  final dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  dio.interceptors.addAll([
    AuthInterceptor(tokenRepository: tokenRepository),
    CamelToSnakeInterceptor(),
    SnakeToCamelInterceptor(),
    NetworkLoggerInterceptor(),
  ]);

  return dio;
}
