import 'package:mittens/features/cart/domain/entities/cart.dart';
import 'package:mittens/features/home/data/models/product_model.dart';

class CartModel {
  final int? id;
  final ProductModel product;
  final String size;
  final int amount;
  final String color;

  const CartModel({
    this.id,
    required this.product,
    required this.size,
    required this.amount,
    required this.color,
  });

  Cart toEntity() {
    return Cart(
      id: id,
      product: product.toEntity(),
      size: size,
      amount: amount,
      color: color,
    );
  }

  factory CartModel.fromEntity(Cart cart) {
    return CartModel(
      id: cart.id,
      product: ProductModel.fromEntity(cart.product),
      size: cart.size,
      amount: cart.amount,
      color: cart.color,
    );
  }

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'],
      product: ProductModel.fromJson(json['product']),
      size: json['size'],
      amount: json['amount'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'productId': product.id,
      'size': size,
      'amount': amount,
      'color': color,
    };
  }
}
