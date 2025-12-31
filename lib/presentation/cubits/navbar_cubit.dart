import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'navbar_state.dart';

class NavbarCubit extends Cubit<NavbarState> {
  NavbarCubit() : super(NavbarHome(index: 0));

  void changePage(int index) {
    if (index == 0) emit(NavbarHome(index: 0));
    if (index == 1) emit(NavbarSearch(index: 1));
    if (index == 2) emit(NavbarFavourites(index: 2));
    if (index == 3) emit(NavbarCart(index: 3));
    if (index == 4) emit(NavbarProfile(index: 4));
  }
}
