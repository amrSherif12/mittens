import 'package:dio/dio.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/orders/data/models/order_model.dart';

import '../../../../core/services/data_source_request_handler.dart';

abstract class OrdersRemoteDataSource {
  Future<List<OrderModel>> getOrders();

  Future<void> addOrder(OrderModel order);
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final DataSourceRequestHandler requestHandler;
  final Dio dio;

  OrdersRemoteDataSourceImpl({required this.requestHandler, required this.dio});

  @override
  Future<void> addOrder(OrderModel order) {
    return requestHandler.handleDataSourceRequest(() async {
      await dio.post('orders', data: order.toJson());
    });
  }

  @override
  Future<List<OrderModel>> getOrders() {
    return requestHandler.handleDataSourceRequest<List<OrderModel>>(() async {
      final response = await dio.get('orders');
      return (response.data as List)
          .map((json) => OrderModel.fromJson(json))
          .toList();
    });
  }
}
