import 'package:mittens/features/home/data/models/product_model.dart';
import 'package:mittens/features/home/domain/entities/home_products.dart';

class HomeProductsDTO {
  final List<ProductModel> topDiscounts;
  final List<ProductModel> topSellers;

  HomeProductsDTO({required this.topDiscounts, required this.topSellers});

  HomeProducts toEntity() {
    return HomeProducts(
      topDiscounts: topDiscounts.map((product) => product.toEntity()).toList(),
      topSellers: topSellers.map((product) => product.toEntity()).toList(),
    );
  }
}
