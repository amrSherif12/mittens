import 'package:dartz/dartz.dart' hide Order;
import 'package:mittens/core/errors/failures.dart';

import '../entities/order.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<Order>>> getOrders();
  Future<Either<Failure, Unit>> addOrder(Order order);
}
