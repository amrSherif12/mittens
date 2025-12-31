import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:mittens/core/network/dio_client.dart';
import 'package:mittens/core/services/data_source_request_handler.dart';
import 'package:mittens/core/services/repo_request_handler.dart';
import 'package:mittens/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:mittens/features/auth/data/datasources/token_local_data_source.dart';
import 'package:mittens/features/auth/data/repositories/auth_repository.dart';
import 'package:mittens/features/auth/data/repositories/token_repository.dart';
import 'package:mittens/features/auth/domain/repositories/auth_repository.dart';
import 'package:mittens/features/auth/domain/repositories/token_repository.dart';
import 'package:mittens/features/auth/domain/usecases/login.dart';
import 'package:mittens/features/auth/domain/usecases/signup.dart';
import 'package:mittens/features/cart/data/datasources/cart_remote_data_source.dart';
import 'package:mittens/features/cart/data/repositories/cart_repository.dart';
import 'package:mittens/features/cart/domain/repositories/cart_repository.dart';
import 'package:mittens/features/cart/domain/usecases/add_cart_item.dart';
import 'package:mittens/features/cart/domain/usecases/update_cart_item_amount.dart';
import 'package:mittens/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:mittens/features/favourites/presentation/cubits/favourites_cubit.dart';
import 'package:mittens/features/home/data/datasources/product_remote_data_source.dart';
import 'package:mittens/features/home/data/repositories/product_repository_impl.dart';
import 'package:mittens/features/home/domain/repositories/products_repository.dart';
import 'package:mittens/features/home/presentation/cubits/home_cubit.dart';
import 'package:mittens/features/orders/data/datasources/orders_remote_data_source.dart';
import 'package:mittens/features/orders/data/repositories/orders_repository.dart';
import 'package:mittens/features/orders/domain/repositories/orders_repository.dart';
import 'package:mittens/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:mittens/features/profile/data/datasources/user_info_remote_data_source.dart';
import 'package:mittens/features/profile/data/repositories/user_info_repository.dart';
import 'package:mittens/features/profile/domain/repositories/user_info_repository.dart';
import 'package:mittens/features/profile/domain/usecases/update_user_info.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:mittens/features/profile/presentation/cubits/profile_entry_cubit.dart';
import 'package:mittens/features/search/presentation/cubits/search_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'network/network_info.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Cubits
  sl.registerFactory(() => HomeCubit(productRepository: sl()));
  sl.registerLazySingleton(() => FavouritesCubit(productRepository: sl()));
  sl.registerFactory(() => SearchCubit(productRepository: sl()));
  sl.registerFactory(
    () => CartCubit(
      cartRepository: sl(),
      updateCartItemUseCase: sl(),
      addCartItemUseCase: sl(),
    ),
  );
  sl.registerFactory(
    () => ProfileCubit(
      updateUserInfoUseCase: sl(),
      userInfoRepository: sl(),
      authRepository: sl(),
    ),
  );
  sl.registerFactory(() => ProfileEntryCubit(tokenRepository: sl()));
  sl.registerFactory(
    () => OrdersCubit(ordersRepository: sl(), userInfoRepository: sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => UpdateCartItemUseCase(sl()));
  sl.registerLazySingleton(() => AddCartItemUseCase(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => SignupUseCase(sl()));
  sl.registerLazySingleton(() => UpdateUserInfoUseCase(sl()));

  // Repos
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: sl(), requestHandler: sl()),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(remoteDataSource: sl(), requestHandler: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      requestHandler: sl(),
      remoteDataSource: sl(),
      tokenRepository: sl(),
    ),
  );
  sl.registerLazySingleton<TokenRepository>(
    () => TokenRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<UserInfoRepository>(
    () => UserInfoRepositoryImpl(remoteDataSource: sl(), requestHandler: sl()),
  );
  sl.registerLazySingleton<OrdersRepository>(
    () => OrdersRepositoryImpl(remoteDataSource: sl(), requestHandler: sl()),
  );

  // Remote Data sources
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(dio: sl(), requestHandler: sl()),
  );
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(dio: sl(), requestHandler: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: sl(), requestHandler: sl()),
  );
  sl.registerLazySingleton<UserInfoRemoteDataSource>(
    () => UserInfoRemoteDataSourceImpl(dio: sl(), requestHandler: sl()),
  );
  sl.registerLazySingleton<OrdersRemoteDataSource>(
    () => OrdersRemoteDataSourceImpl(dio: sl(), requestHandler: sl()),
  );

  // Local Data sources
  sl.registerLazySingleton<TokenLocalDataSource>(
    () => TokenLocalDataSourceImpl(prefs: sl()),
  );

  // Network
  sl.registerLazySingleton(() => createDio(sl()));
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance());

  // Storage
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);

  // Services
  sl.registerLazySingleton<RepoRequestHandler>(
    () => RepoRequestHandlerImpl(tokenRepository: sl()),
  );
  sl.registerLazySingleton<DataSourceRequestHandler>(
    () => DataSourceRequestHandlerImpl(networkInfo: sl()),
  );
}
