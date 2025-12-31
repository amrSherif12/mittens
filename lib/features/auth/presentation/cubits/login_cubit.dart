import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/auth/domain/usecases/login.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginCubit({required this.loginUseCase}) : super(LoginInitial());

  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    Either<Failure, String> response = await loginUseCase(email, password);
    response.fold(
      (failure) => emit(LoginError(message: failure.message)),
      (token) => emit(LoginSuccess()),
    );
  }
}
