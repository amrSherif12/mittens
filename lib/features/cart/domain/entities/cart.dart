import 'package:equatable/equatable.dart';
import 'package:mittens/features/home/domain/entities/product.dart';

class Cart extends Equatable {
  final int? id;
  final Product product;
  final String size;
  final int amount;
  final String color;

  const Cart({
    this.id,
    required this.product,
    required this.size,
    required this.amount,
    required this.color,
  });

  Cart copyWith({
    int? id,
    Product? product,
    String? size,
    int? amount,
    String? color,
  }) {
    return Cart(
      id: id ?? this.id,
      product: product ?? this.product,
      size: size ?? this.size,
      amount: amount ?? this.amount,
      color: color ?? this.color,
    );
  }

  @override
  List<Object?> get props => [id, product, size, amount, color];
}
