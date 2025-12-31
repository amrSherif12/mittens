import 'package:dartz/dartz.dart';
import 'package:mittens/core/validators/email_validator.dart';
import 'package:mittens/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/errors/failures.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, String>> call(String email, String password) async {
    if (email.isEmpty) {
      return Left(ValidationFailure(message: 'Enter your email'));
    }
    if (password.isEmpty) {
      return Left(ValidationFailure(message: 'Enter your password'));
    }
    if (!EmailValidator.isValidEmail(email)) {
      return Left(ValidationFailure(message: 'Enter a valid email'));
    }
    return await repository.login(email, password);
  }
}
