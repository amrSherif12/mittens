import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/core/routes.dart';
import 'package:mittens/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:mittens/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:mittens/features/orders/presentation/pages/orders_page.dart';
import 'package:mittens/features/profile/presentation/pages/user_info_page.dart';
import 'package:mittens/presentation/cubits/navbar_cubit.dart';
import 'package:mittens/presentation/pages/navbar_page.dart';
import 'package:mittens/presentation/pages/product_page.dart';
import 'package:mittens/presentation/pages/undefined_page.dart';

import '../../core/di.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.nav:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => NavbarCubit(),
            child: NavbarPage(),
          ),
        );
      case Routes.product:
        final args = settings.arguments as ProductPage;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => CartCubit(
              cartRepository: sl(),
              updateCartItemUseCase: sl(),
              addCartItemUseCase: sl(),
            ),
            child: ProductPage(product: args.product),
          ),
        );
      case Routes.userInformation:
        final args = settings.arguments as UserInfoPage;
        return MaterialPageRoute(
          builder: (context) => UserInfoPage(
            userInfo: args.userInfo,
            updateUserInfoUseCase: sl(),
          ),
        );
      case Routes.orders:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) =>
                OrdersCubit(ordersRepository: sl(), userInfoRepository: sl()),
            child: OrdersPage(),
          ),
        );
      default:
        return MaterialPageRoute(builder: (context) => UndefinedPage());
    }
  }
}
