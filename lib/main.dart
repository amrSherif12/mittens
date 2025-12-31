import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/core/di.dart';
import 'package:mittens/presentation/app/app.dart';

import 'features/favourites/presentation/cubits/favourites_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FavouritesCubit(productRepository: sl()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

// Get-ChildItem -Recurse -Filter *.dart | Get-Content | Measure-Object -Line
