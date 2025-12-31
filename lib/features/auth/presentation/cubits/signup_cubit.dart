import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';
import 'package:mittens/features/auth/domain/usecases/signup.dart';

import '../../../../core/errors/failures.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupUseCase signupUseCase;
  SignupCubit({required this.signupUseCase}) : super(SignupInitial());

  Future<void> signup(
    String email,
    String password,
    String confirmPassword,
    String gender,
  ) async {
    emit(SignupLoading());
    Either<Failure, String> response = await signupUseCase(
      email,
      password,
      confirmPassword,
      gender,
    );
    response.fold(
      (failure) => emit(SignupError(message: failure.message)),
      (token) => emit(SignupSuccess()),
    );
  }
}
