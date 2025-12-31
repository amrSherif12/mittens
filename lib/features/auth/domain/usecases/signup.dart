import 'package:dartz/dartz.dart';
import 'package:mittens/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/validators/email_validator.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<Either<Failure, String>> call(
    String email,
    String password,
    String confirmPassword,
    String gender,
  ) async {
    if (email.isEmpty) {
      return Left(ValidationFailure(message: 'Enter your email'));
    }
    if (password.isEmpty) {
      return Left(ValidationFailure(message: 'Enter your password'));
    }
    if (confirmPassword.isEmpty) {
      return Left(ValidationFailure(message: 'Confirm your password'));
    }
    if (!EmailValidator.isValidEmail(email)) {
      return Left(ValidationFailure(message: 'Enter a valid email'));
    }
    if (password != confirmPassword) {
      return Left(
        ValidationFailure(message: 'Password doesn\'t match confirmation'),
      );
    }
    return await repository.signup(email, password, gender);
  }
}
