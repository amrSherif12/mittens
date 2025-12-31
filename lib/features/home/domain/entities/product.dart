import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final List<String> sizes;
  final List<String> colors;
  final int price;
  final String img;
  final int sold;
  final int quantity;
  final double discount;
  final String gender;

  const Product({
    required this.id,
    required this.name,
    required this.sizes,
    required this.colors,
    required this.price,
    required this.img,
    required this.sold,
    required this.quantity,
    required this.discount,
    required this.gender,
  });

  Product copyWith({
    int? id,
    String? name,
    List<String>? sizes,
    List<String>? colors,
    int? price,
    String? img,
    int? sold,
    int? quantity,
    double? discount,
    String? gender,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      sizes: sizes ?? this.sizes,
      colors: colors ?? this.colors,
      price: price ?? this.price,
      img: img ?? this.img,
      sold: sold ?? this.sold,
      quantity: quantity ?? this.quantity,
      discount: discount ?? this.discount,
      gender: gender ?? this.gender,
    );
  }

  @override
  List<Object?> get props => [id, name, sizes, colors, price, img, gender];
}
