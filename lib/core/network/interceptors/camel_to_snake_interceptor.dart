import 'package:dio/dio.dart';
import '../case_converter.dart';

class CamelToSnakeInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.data is FormData) {
      handler.next(options);
      return;
    }
    if (options.data is Map || options.data is List) {
      options.data = convertKeysToSnake(options.data);
    }

    handler.next(options);
  }
}
