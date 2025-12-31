part of 'profile_entry_cubit.dart';

@immutable
sealed class ProfileEntryState {}

final class ProfileEntryLogin extends ProfileEntryState {}

final class ProfileEntrySignup extends ProfileEntryState {}

final class ProfileEntryProfile extends ProfileEntryState {}
