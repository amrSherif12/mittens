import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/cart/data/datasources/cart_remote_data_source.dart';
import 'package:mittens/features/cart/domain/entities/cart.dart';
import 'package:mittens/features/cart/domain/repositories/cart_repository.dart';

import '../models/cart_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;
  final RepoRequestHandler requestHandler;

  CartRepositoryImpl({
    required this.remoteDataSource,
    required this.requestHandler,
  });

  @override
  Future<Either<Failure, Unit>> deleteCartItem(int id) {
    return requestHandler.handleRepoRequestWithAuthCheck<Unit>(() async {
      return await remoteDataSource.deleteCartItem(id);
    });
  }

  @override
  Future<Either<Failure, List<Cart>>> getCartItems() {
    return requestHandler.handleRepoRequestWithAuthCheck<List<Cart>>(() async {
      List<CartModel> cartItems = await remoteDataSource.getCartItems();
      return cartItems.map((item) => item.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, Unit>> updateCartItemAmount(int id, int amount) {
    return requestHandler.handleRepoRequestWithAuthCheck<Unit>(() async {
      return await remoteDataSource.updateCartItem(id, amount);
    });
  }

  @override
  Future<Either<Failure, Unit>> addCartItem(Cart cart) {
    return requestHandler.handleRepoRequestWithAuthCheck<Unit>(() async {
      final response = await remoteDataSource.addCartItem(CartModel.fromEntity(cart));
      return response;
    });
  }
}
