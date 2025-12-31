import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login(String email, String password);

  Future<Either<Failure, String>> signup(
    String email,
    String password,
    String gender,
  );

  Future<Either<Failure, Unit>> logout();
}
