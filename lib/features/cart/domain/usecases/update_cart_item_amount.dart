import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/cart/domain/repositories/cart_repository.dart';

class UpdateCartItemUseCase {
  final CartRepository repository;

  UpdateCartItemUseCase(this.repository);

  Future<Either<Failure, Unit>> call(int id, int amount) async {
    if (amount < 1)
      return Left(ValidationFailure(message: 'Amount can\'t be less than one'));
    return await repository.updateCartItemAmount(id, amount);
  }
}
