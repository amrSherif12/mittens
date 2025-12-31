import 'package:dartz/dartz.dart';
import 'package:mittens/features/home/domain/entities/home_products.dart';
import 'package:mittens/features/home/domain/entities/product.dart';
import 'package:mittens/features/search/domain/entities/filters.dart';

import '../../../../core/errors/failures.dart';

abstract class ProductRepository {
  Future<Either<Failure, HomeProducts>> getHomeProducts();

  Future<Either<Failure, List<Product>>> getFavouriteProducts();

  Future<Either<Failure, Unit>> toggleFavouriteProduct(int productId);

  Future<Either<Failure, List<Product>>> searchProducts(Filters filters);
}
