import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:mittens/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:mittens/features/cart/presentation/pages/cart_page.dart';
import 'package:mittens/features/favourites/presentation/pages/favourites_page.dart';
import 'package:mittens/features/home/presentation/cubits/home_cubit.dart';
import 'package:mittens/features/home/presentation/pages/home_page.dart';
import 'package:mittens/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_entry_cubit.dart';
import 'package:mittens/features/profile/presentation/pages/profile_entry_page.dart';
import 'package:mittens/features/search/presentation/cubits/search_cubit.dart';
import 'package:mittens/features/search/presentation/pages/search_page.dart';
import 'package:mittens/presentation/cubits/navbar_cubit.dart';

import '../../core/di.dart';

class NavbarPage extends StatefulWidget {
  const NavbarPage({super.key});

  @override
  State<NavbarPage> createState() => _NavbarPageState();
}

class _NavbarPageState extends State<NavbarPage> {
  final List<Widget> pages = [
    BlocProvider(
      create: (context) => HomeCubit(productRepository: sl()),
      child: HomePage(),
    ),
    BlocProvider(
      create: (context) => SearchCubit(productRepository: sl()),
      child: SearchPage(),
    ),
    FavouritesPage(),
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CartCubit(
            cartRepository: sl(),
            updateCartItemUseCase: sl(),
            addCartItemUseCase: sl(),
          ),
        ),
        BlocProvider(
          create: (context) =>
              OrdersCubit(ordersRepository: sl(), userInfoRepository: sl()),
        ),
      ],
      child: CartPage(),
    ),
    BlocProvider(
      create: (context) => ProfileEntryCubit(tokenRepository: sl()),
      child: ProfileEntryPage(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavbarCubit, NavbarState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(child: pages[state.index]),
          bottomNavigationBar: SafeArea(
            child: Container(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey[300]!)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: GNav(
                  selectedIndex: state.index,
                  tabBorderRadius: 15,
                  tabActiveBorder: Border.all(color: Colors.grey, width: 0.8),
                  duration: Duration(milliseconds: 400),
                  gap: 5,
                  iconSize: 24,
                  backgroundColor: Colors.white,
                  textStyle: TextStyle(color: Colors.grey[900]),
                  color: Colors.grey[900],
                  activeColor: Colors.grey[900],
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                  onTabChange: (index) =>
                      BlocProvider.of<NavbarCubit>(context).changePage(index),
                  tabs: [
                    GButton(
                      iconActiveColor: Colors.grey[800],
                      iconColor: Colors.grey[700],
                      icon: Icons.home_outlined,
                      text: 'Home',
                    ),
                    GButton(
                      iconActiveColor: Colors.grey[800],
                      iconColor: Colors.grey[700],
                      icon: Icons.search,
                      text: 'Search',
                    ),
                    GButton(
                      iconActiveColor: Colors.grey[800],
                      iconColor: Colors.grey[700],
                      icon: Icons.favorite_border_rounded,
                      text: 'Favourites',
                    ),
                    GButton(
                      iconActiveColor: Colors.grey[800],
                      iconColor: Colors.grey[700],
                      icon: Icons.local_mall_outlined,
                      text: 'Cart',
                    ),
                    GButton(
                      iconActiveColor: Colors.grey[800],
                      iconColor: Colors.grey[700],
                      icon: Icons.account_circle_outlined,
                      text: 'Profile',
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
