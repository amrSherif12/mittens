import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});
}

class OfflineFailure extends Failure {
  const OfflineFailure() : super(message: "No internet connection.");

  @override
  List<Object?> get props => [];
}

class ServerFailure extends Failure {
  const ServerFailure() : super(message: "Server error occurred.");

  @override
  List<Object?> get props => [];
}

class UnknownFailure extends Failure {
  const UnknownFailure({super.message = "Unknown error occurred."});

  @override
  List<Object?> get props => [];
}

class BadRequestFailure extends Failure {
  const BadRequestFailure() : super(message: "Some information is incorrect.");

  @override
  List<Object?> get props => [];
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure() : super(message: "You need to login first.");

  @override
  List<Object?> get props => [];
}

class NotFoundFailure extends Failure {
  const NotFoundFailure() : super(message: "Requested item was not found.");

  @override
  List<Object?> get props => [];
}

class ValidationFailure extends Failure {
  const ValidationFailure({super.message = 'Invalid input'});

  @override
  List<Object?> get props => [message];
}
