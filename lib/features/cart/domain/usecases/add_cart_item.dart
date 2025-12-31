import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/cart/domain/repositories/cart_repository.dart';

import '../entities/cart.dart';

class AddCartItemUseCase {
  final CartRepository repository;

  const AddCartItemUseCase(this.repository);

  Future<Either<Failure, Unit>> call(Cart cart) async {
    if (cart.color == '') {
      return Left(ValidationFailure(message: 'Choose a color'));
    }
    if (cart.size == '') {
      return Left(ValidationFailure(message: 'Choose a size'));
    }
    return await repository.addCartItem(cart);
  }
}
