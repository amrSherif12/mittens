import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/cart/domain/entities/cart.dart';

abstract class CartRepository {
  Future<Either<Failure, List<Cart>>> getCartItems();
  Future<Either<Failure, Unit>> deleteCartItem(int id);
  Future<Either<Failure, Unit>> updateCartItemAmount(int id, int amount);
  Future<Either<Failure, Unit>> addCartItem(Cart cart);
}
