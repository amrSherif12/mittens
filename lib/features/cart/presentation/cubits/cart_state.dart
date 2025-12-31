part of 'cart_cubit.dart';

@immutable
sealed class CartState {}

final class CartLoading extends CartState {}

final class CartLoaded extends CartState {
  final List<Cart> cartItems;
  final int total;
  final int totalDiscount;
  final String? message;

  CartLoaded({
    required this.cartItems,
    required this.total,
    required this.totalDiscount,
    this.message,
  });
}

final class CartNoData extends CartState {}

final class CartError extends CartState {
  final String message;

  CartError({required this.message});
}

class CartMessage extends CartState {
  final String message;

  CartMessage({required this.message});
}
