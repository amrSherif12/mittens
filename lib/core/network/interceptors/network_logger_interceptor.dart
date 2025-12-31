import 'dart:convert';
import 'package:dio/dio.dart';

class NetworkLoggerInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('''
┌────────────────────── REQUEST ──────────────────────
│ ${options.method} ${options.uri}
│
│ Headers:
│ ${_prettyJson(options.headers)}
│
│ Body:
│ ${_prettyJson(options.data)}
└─────────────────────────────────────────────────────
''');

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('''
┌────────────────────── RESPONSE ─────────────────────
│ ${response.requestOptions.method} ${response.requestOptions.uri}
│ Status: ${response.statusCode}
│
│ Headers:
│ ${_prettyJson(response.headers.map)}
│
│ Body:
│ ${_prettyJson(response.data)}
└─────────────────────────────────────────────────────
''');

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('''
┌────────────────────── ERROR ────────────────────────
│ ${err.requestOptions.method} ${err.requestOptions.uri}
│ Message: ${err.message}
│
│ Status: ${err.response?.statusCode}
│
│ Response:
│ ${_prettyJson(err.response?.data)}
└─────────────────────────────────────────────────────
''');

    handler.next(err);
  }

  String _prettyJson(dynamic data) {
    try {
      if (data == null) return 'null';
      if (data is String) return data;
      const encoder = JsonEncoder.withIndent('  ');
      return encoder.convert(data);
    } catch (_) {
      return data.toString();
    }
  }
}
