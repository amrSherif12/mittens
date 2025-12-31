import 'package:mittens/features/cart/domain/entities/cart.dart';

class Order {
  final int? id;
  final List<Cart> items;
  final String address;
  final String status;
  final DateTime orderDate;

  Order({
    this.id,
    required this.items,
    required this.address,
    required this.status,
    required this.orderDate,
  });

  Order copyWith({
    int? id,
    List<Cart>? items,
    String? address,
    String? status,
    DateTime? orderDate,
  }) {
    return Order(
      id: id ?? this.id,
      items: items ?? this.items,
      address: address ?? this.address,
      status: status ?? this.status,
      orderDate: orderDate ?? this.orderDate,
    );
  }

  double get totalPrice {
    return items.fold(0, (total, cart) {
      final product = cart.product;
      final priceAfterDiscount =
          product.price - (product.price * product.discount);
      return total + (priceAfterDiscount * cart.amount);
    });
  }
}
