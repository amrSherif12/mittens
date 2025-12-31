import 'package:dio/dio.dart';
import '../case_converter.dart';

class SnakeToCamelInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.data is Map || response.data is List) {
      response.data = convertKeysToCamel(response.data);
    }

    handler.next(response);
  }
}
