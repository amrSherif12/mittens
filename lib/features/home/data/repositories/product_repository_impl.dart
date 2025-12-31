import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/home/data/DTOs/home_products_dto.dart';
import 'package:mittens/features/home/data/datasources/product_remote_data_source.dart';
import 'package:mittens/features/home/data/models/product_model.dart';
import 'package:mittens/features/home/domain/entities/product.dart';
import 'package:mittens/features/home/domain/repositories/products_repository.dart';
import 'package:mittens/features/search/data/models/filters_model.dart';
import 'package:mittens/features/search/domain/entities/filters.dart';

import '../../domain/entities/home_products.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final RepoRequestHandler requestHandler;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.requestHandler,
  });

  @override
  Future<Either<Failure, HomeProducts>> getHomeProducts() async {
    return requestHandler.handleRepoRequest<HomeProducts>(() async {
      HomeProductsDTO products = await remoteDataSource.getHomeProducts();
      return products.toEntity();
    });
  }

  @override
  Future<Either<Failure, List<Product>>> getFavouriteProducts() async {
    return requestHandler.handleRepoRequestWithAuthCheck<List<Product>>(
      () async {
        List<ProductModel> products = await remoteDataSource
            .getFavouriteProducts();
        return products.map((product) => product.toEntity()).toList();
      },
    );
  }

  @override
  Future<Either<Failure, Unit>> toggleFavouriteProduct(int productId) {
    return requestHandler.handleRepoRequestWithAuthCheck<Unit>(() async {
       await remoteDataSource.toggleFavouriteProduct(productId);
       return unit;
    });
  }

  @override
  Future<Either<Failure, List<Product>>> searchProducts(Filters filters) {
    return requestHandler.handleRepoRequest(() async {
      List<ProductModel> products = await remoteDataSource.searchProducts(
        FiltersModel.fromEntity(filters),
      );
      return products.map((product) => product.toEntity()).toList();
    });
  }
}
