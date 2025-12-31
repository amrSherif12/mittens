import 'package:dartz/dartz.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/auth/domain/repositories/token_repository.dart';

import '../errors/exceptions.dart';

abstract class RepoRequestHandler {
  Future<Either<Failure, T>> handleRepoRequestWithAuthCheck<T>(
    Future<T> Function() request,
  );
  Future<Either<Failure, T>> handleRepoRequest<T>(Future<T> Function() request);
}

class RepoRequestHandlerImpl implements RepoRequestHandler {
  final TokenRepository tokenRepository;

  RepoRequestHandlerImpl({required this.tokenRepository});

  @override
  Future<Either<Failure, T>> handleRepoRequestWithAuthCheck<T>(
    Future<T> Function() request,
  ) async {
    if (tokenRepository.getToken() == null) {
      return Left(UnauthorizedFailure());
    } else {
      return await handleRepoRequest(request);
    }
  }

  @override
  Future<Either<Failure, T>> handleRepoRequest<T>(
    Future<T> Function() request,
  ) async {
    try {
      final result = await request();
      return Right(result);
    } on ServerException {
      return Left(ServerFailure());
    } on InternetException {
      return Left(OfflineFailure());
    } on BadRequestException {
      return Left(BadRequestFailure());
    } on UnauthorizedException {
      return Left(UnauthorizedFailure());
    } on NotFoundException {
      return Left(NotFoundFailure());
    } catch (e) {
      return Left(UnknownFailure());
    }
  }
}
