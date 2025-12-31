import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/core/routes.dart';
import 'package:mittens/features/favourites/presentation/cubits/favourites_cubit.dart';
import 'package:mittens/presentation/app/router.dart';

import '../../core/di.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    BlocProvider.of<FavouritesCubit>(context).getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'f',
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontWeight: FontWeight.w900),
          bodyMedium: TextStyle(fontWeight: FontWeight.w900),
          bodySmall: TextStyle(fontWeight: FontWeight.w900),
          titleLarge: TextStyle(fontWeight: FontWeight.w900),
          titleMedium: TextStyle(fontWeight: FontWeight.w900),
          titleSmall: TextStyle(fontWeight: FontWeight.w900),
          labelLarge: TextStyle(fontWeight: FontWeight.w900),
          labelMedium: TextStyle(fontWeight: FontWeight.w900),
          labelSmall: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: Routes.nav,
    );
  }
}
