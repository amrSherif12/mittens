import 'package:mittens/features/cart/data/models/cart_model.dart';
import 'package:mittens/features/orders/domain/entities/order.dart';

class OrderModel {
  final int? id;
  final List<CartModel> items;
  final String address;
  final String status;
  final DateTime orderDate;

  OrderModel({
    required this.id,
    required this.items,
    required this.address,
    required this.status,
    required this.orderDate,
  });

  Order toEntity() {
    return Order(
      id: id,
      items: items.map((item) => item.toEntity()).toList(),
      address: address,
      status: status,
      orderDate: orderDate,
    );
  }

  factory OrderModel.fromEntity(Order order) {
    return OrderModel(
      id: order.id,
      items: order.items.map((item) => CartModel.fromEntity(item)).toList(),
      address: order.address,
      status: order.status,
      orderDate: order.orderDate,
    );
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      items: (json['items'] as List)
          .map((json) => CartModel.fromJson(json))
          .toList(),
      address: json['address'],
      status: json['status'],
      orderDate: DateTime.parse(json['orderDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => item.toJson()).toList(),
      'address': address,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
    };
  }
}
