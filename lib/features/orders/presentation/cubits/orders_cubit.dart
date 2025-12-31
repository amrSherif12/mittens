import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart' hide Order;
import 'package:meta/meta.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/orders/domain/repositories/orders_repository.dart';
import 'package:mittens/features/profile/domain/entities/user_info.dart';
import 'package:mittens/features/profile/domain/repositories/user_info_repository.dart';

import '../../domain/entities/order.dart';

part 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepository ordersRepository;
  final UserInfoRepository userInfoRepository;

  OrdersCubit({
    required this.ordersRepository,
    required this.userInfoRepository,
  }) : super(OrdersLoading());

  Future<void> getOrders() async {
    emit(OrdersLoading());
    Either<Failure, List<Order>> response = await ordersRepository.getOrders();
    response.fold((failure) => emit(OrdersError(message: failure.message)), (
      orders,
    ) {
      if (orders.isEmpty) {
        emit(OrdersNoData());
      } else {
        emit(OrdersLoaded(orders: orders));
      }
    });
  }

  Future<void> addOrder(Order order) async {
    Either<Failure, UserInfo> userInfo = await userInfoRepository.getUserInfo();
    late String address;
    userInfo.fold(
      (failure) {
        emit(OrdersError(message: failure.message));
        return;
      },
      (userInfo) {
        if (userInfo.address.isEmpty) {
          emit(
            OrdersError(
              message: 'Please enter your address in profile page first',
            ),
          );
          return;
        }
        address = userInfo.address;
      },
    );
    Either<Failure, Unit> response = await ordersRepository.addOrder(
      order.copyWith(address: address),
    );
    response.fold(
      (failure) => emit(OrdersError(message: failure.message)),
      (unit) => emit(OrdersMessage(message: 'Order added successfully')),
    );
  }
}
