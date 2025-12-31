import 'package:dartz/dartz.dart' hide Order;
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/orders/data/datasources/orders_remote_data_source.dart';
import 'package:mittens/features/orders/domain/entities/order.dart';
import 'package:mittens/features/orders/domain/repositories/orders_repository.dart';

import '../models/order_model.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final RepoRequestHandler requestHandler;
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepositoryImpl({
    required this.requestHandler,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, Unit>> addOrder(Order order) {
    return requestHandler.handleRepoRequestWithAuthCheck(() async {
      await remoteDataSource.addOrder(OrderModel.fromEntity(order));
      return unit;
    });
  }

  @override
  Future<Either<Failure, List<Order>>> getOrders() {
    return requestHandler.handleRepoRequestWithAuthCheck(() async {
      List<OrderModel> orders = await remoteDataSource.getOrders();
      return orders.map((order) => order.toEntity()).toList();
    });
  }
}
