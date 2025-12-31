import 'package:dio/dio.dart';
import 'package:mittens/core/errors/exceptions.dart';
import 'package:mittens/core/network/api_constants.dart';
import 'package:mittens/features/auth/domain/repositories/token_repository.dart';

class AuthInterceptor extends Interceptor {
  final TokenRepository tokenRepository;

  AuthInterceptor({required this.tokenRepository});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = tokenRepository.getToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
      options.baseUrl = ApiConstants.baseUrl;
    }

    super.onRequest(options, handler);
  }
}
