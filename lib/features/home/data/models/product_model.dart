import 'dart:ffi';

import '../../domain/entities/product.dart';

class ProductModel {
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

  const ProductModel({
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

  Product toEntity() {
    return Product(
      id: id,
      name: name,
      sizes: sizes,
      colors: colors,
      price: price,
      img: img,
      sold: sold,
      quantity: quantity,
      discount: discount,
      gender: gender,
    );
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      name: product.name,
      sizes: product.sizes,
      colors: product.colors,
      price: product.price,
      img: product.img,
      sold: product.sold,
      quantity: product.quantity,
      discount: product.discount,
      gender: product.gender,
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      sizes: json['sizes'],
      colors: json['colors'],
      price: (json['price'] as double).toInt(),
      img: json['img'] ?? '',
      sold: json['sold'],
      quantity: json['quantity'],
      discount: json['discountValue'] != null ? json['discountValue'] / 100 : 0,
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'sizes': sizes,
      'colors': colors,
      'price': price,
      'img': img,
      'sold': sold,
      'quantity': quantity,
      'discount': discount,
      'gender': gender,
    };
  }
}
