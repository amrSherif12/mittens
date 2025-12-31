import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mittens/features/home/domain/entities/home_products.dart';
import 'package:mittens/features/home/domain/entities/product.dart';
import 'package:mittens/features/home/domain/repositories/products_repository.dart';
import 'package:mittens/presentation/app/utils.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final ProductRepository productRepository;

  HomeCubit({required this.productRepository}) : super(HomeLoading());

  Future<void> getProducts() async {
    emit(HomeLoading());
    final products = await productRepository.getHomeProducts();
    products.fold(
      (failure) => emit(HomeError(message: failure.message)),
      (products) => emit(HomeLoaded(homeProducts: products)),
    );
  }
}
