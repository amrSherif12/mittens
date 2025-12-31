import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mittens/core/network/network_info.dart';

import '../errors/exceptions.dart';

abstract class DataSourceRequestHandler {
  Future<T> handleDataSourceRequest<T>(Future<T> Function() request);
}

class DataSourceRequestHandlerImpl implements DataSourceRequestHandler {
  final NetworkInfo networkInfo;

  DataSourceRequestHandlerImpl({required this.networkInfo});

  @override
  Future<T> handleDataSourceRequest<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw InternetException();
        case DioExceptionType.sendTimeout:
          throw InternetException();
        case DioExceptionType.receiveTimeout:
          throw InternetException();
        case DioExceptionType.connectionError:
          throw InternetException();
        case DioExceptionType.unknown:
          if (e.error is SocketException) throw InternetException();
          throw UnknownException();
        case DioExceptionType.badResponse:
          switch (e.response?.statusCode) {
            case 400:
              throw BadRequestException();
            case 401:
              throw UnauthorizedException();
            case 404:
              throw NotFoundException();
            case 500:
            case 501:
            case 502:
            case 503:
              throw ServerException();
            default:
              throw UnknownException();
          }
        case DioExceptionType.cancel:
          throw UnknownException();
        default:
          throw UnknownException();
      }
    } catch (e) {
      if (!(await networkInfo.isConnected)) throw InternetException();
      throw UnknownException();
    }
  }
}
