import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:mittens/core/network/api_constants.dart';
import 'package:mittens/core/services/data_source_request_handler.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/cart/data/models/cart_model.dart';

abstract class CartRemoteDataSource {
  Future<List<CartModel>> getCartItems();

  Future<Unit> deleteCartItem(int id);

  Future<Unit> updateCartItem(int id, int amount);

  Future<Unit> addCartItem(CartModel cart);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final DataSourceRequestHandler requestHandler;
  final Dio dio;

  CartRemoteDataSourceImpl({required this.requestHandler, required this.dio});

  @override
  Future<Unit> deleteCartItem(int id) {
    return requestHandler.handleDataSourceRequest<Unit>(() async {
      await dio.delete('cart/$id');
      return unit;
    });
  }

  @override
  Future<List<CartModel>> getCartItems() {
    return requestHandler.handleDataSourceRequest<List<CartModel>>(() async {
      final response = await dio.get('cart');
      return (response.data as List)
          .map((json) => CartModel.fromJson(json))
          .toList();
    });
  }

  @override
  Future<Unit> updateCartItem(int id, int amount) {
    return requestHandler.handleDataSourceRequest<Unit>(() async {
      await dio.put('cart/$id', data: {'amount': amount});
      return unit;
    });
  }

  @override
  Future<Unit> addCartItem(CartModel cart) {
    return requestHandler.handleDataSourceRequest<Unit>(() async {
      await dio.post('cart', data: cart.toJson());
      return unit;
    });
  }
}
