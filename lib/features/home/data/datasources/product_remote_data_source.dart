import 'package:dio/dio.dart';
import 'package:mittens/core/network/api_constants.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/home/data/DTOs/home_products_dto.dart';
import 'package:mittens/features/home/data/models/product_model.dart';
import 'package:mittens/features/search/data/models/filters_model.dart';

import '../../../../core/services/data_source_request_handler.dart';

abstract class ProductRemoteDataSource {
  Future<HomeProductsDTO> getHomeProducts();

  Future<List<ProductModel>> getFavouriteProducts();

  Future<void> toggleFavouriteProduct(int productId);

  Future<List<ProductModel>> searchProducts(FiltersModel filters);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;
  final DataSourceRequestHandler requestHandler;

  ProductRemoteDataSourceImpl({
    required this.dio,
    required this.requestHandler,
  });

  @override
  Future<HomeProductsDTO> getHomeProducts() async {
    return requestHandler.handleDataSourceRequest<HomeProductsDTO>(() async {
      final response = await dio.get('home');
      final data = response.data;
      List<ProductModel> topDiscounts = (data['topDiscounts'] as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
      List<ProductModel> topSellers = (data['topSellers'] as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
      return HomeProductsDTO(
        topDiscounts: topDiscounts,
        topSellers: topSellers,
      );
    });
  }

  @override
  Future<List<ProductModel>> getFavouriteProducts() async {
    return requestHandler.handleDataSourceRequest<List<ProductModel>>(() async {
      final response = await dio.get('favourites');
      final data = response.data;
      return (data as List).map((json) => ProductModel.fromJson(json)).toList();
    });
  }

  @override
  Future<void> toggleFavouriteProduct(int productId) async {
    return requestHandler.handleDataSourceRequest(() async {
       await dio.post('favourites', data: {'productId': productId});
    });
  }

  @override
  Future<List<ProductModel>> searchProducts(FiltersModel filters) {
    return requestHandler.handleDataSourceRequest<List<ProductModel>>(() async {
      final response = await dio.post('search', data: filters.toJson());
      return (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
    });
  }
}
