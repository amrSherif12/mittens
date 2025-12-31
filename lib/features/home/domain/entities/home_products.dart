import 'package:mittens/features/home/domain/entities/product.dart';

class HomeProducts {
  final List<Product> topDiscounts;
  final List<Product> topSellers;

  HomeProducts({required this.topDiscounts, required this.topSellers});
}
