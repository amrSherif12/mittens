import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:mittens/features/auth/domain/repositories/auth_repository.dart';
import 'package:mittens/features/auth/domain/repositories/token_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final RepoRequestHandler requestHandler;
  final AuthRemoteDataSource remoteDataSource;
  final TokenRepository tokenRepository;

  AuthRepositoryImpl({
    required this.requestHandler,
    required this.remoteDataSource,
    required this.tokenRepository,
  });

  @override
  Future<Either<Failure, String>> login(String email, String password) {
    return requestHandler.handleRepoRequest<String>(() async {
      String token = await remoteDataSource.login(email, password);
      await tokenRepository.saveToken(token);
      return token;
    });
  }

  @override
  Future<Either<Failure, Unit>> logout() {
    return requestHandler.handleRepoRequest<Unit>(() async {
      await tokenRepository.clearToken();
      return unit;
    });
  }

  @override
  Future<Either<Failure, String>> signup(
    String email,
    String password,
    String gender,
  ) {
    return requestHandler.handleRepoRequest<String>(() async {
      String token = await remoteDataSource.signup(email, password, gender);
      await tokenRepository.saveToken(token);
      return token;
    });
  }
}
