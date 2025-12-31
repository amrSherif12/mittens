part of 'navbar_cubit.dart';

@immutable
sealed class NavbarState {
  final int index;

  const NavbarState({required this.index});
}

final class NavbarHome extends NavbarState {
  const NavbarHome({required super.index});
}

final class NavbarSearch extends NavbarState {
  const NavbarSearch({required super.index});
}

final class NavbarFavourites extends NavbarState {
  const NavbarFavourites({required super.index});
}

final class NavbarCart extends NavbarState {
  const NavbarCart({required super.index});
}

final class NavbarProfile extends NavbarState {
  const NavbarProfile({required super.index});
}

final class NavbarLogin extends NavbarState {
  const NavbarLogin({required super.index});
}

final class NavbarSignup extends NavbarState {
  const NavbarSignup({required super.index});
}
