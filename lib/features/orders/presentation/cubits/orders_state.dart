part of 'orders_cubit.dart';

@immutable
sealed class OrdersState {}

final class OrdersLoading extends OrdersState {}

final class OrdersNoData extends OrdersState {}

final class OrdersMessage extends OrdersState {
  final String message;

  OrdersMessage({required this.message});
}

final class OrdersLoaded extends OrdersState {
  final List<Order> orders;

  OrdersLoaded({required this.orders});
}

final class OrdersError extends OrdersState {
  final String message;

  OrdersError({required this.message});
}
