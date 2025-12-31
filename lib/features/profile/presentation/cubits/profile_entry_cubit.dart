import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mittens/features/auth/domain/repositories/token_repository.dart';

part 'profile_entry_state.dart';

class ProfileEntryCubit extends Cubit<ProfileEntryState> {
  final TokenRepository tokenRepository;

  ProfileEntryCubit({required this.tokenRepository})
    : super(ProfileEntryLogin());

  void getPage() {
    String? token = tokenRepository.getToken();
    if (token == null) {
      emit(ProfileEntryLogin());
    } else {
      emit(ProfileEntryProfile());
    }
  }

  void openLogin() => emit(ProfileEntryLogin());

  void openSignup() => emit(ProfileEntrySignup());

  void openProfile() => emit(ProfileEntryProfile());
}
