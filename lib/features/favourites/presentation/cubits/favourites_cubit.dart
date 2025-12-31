import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/home/domain/entities/product.dart';
import 'package:mittens/features/home/domain/repositories/products_repository.dart';

part 'favourites_state.dart';

class FavouritesCubit extends Cubit<FavouritesState> {
  final ProductRepository productRepository;

  FavouritesCubit({required this.productRepository})
    : super(FavouritesLoading(favourites: {}));

  void emptyFavourites() {
    emit(FavouritesNoData(favourites: {}));
  }

  Future<void> toggleProduct(int productId) async {
    if (state is! FavouritesLoaded && state is! FavouritesNoData) return;

    final wasFavourite = state.favourites.contains(productId);

    final updatedFavourites = Set<int>.from(state.favourites);
    final List<Product> updatedProducts =
    state is FavouritesLoaded
        ? List.from((state as FavouritesLoaded).products)
        : [];

    if (wasFavourite) {
      updatedFavourites.remove(productId);
      updatedProducts.removeWhere((p) => p.id == productId);
    } else {
      updatedFavourites.add(productId);
    }

    if (updatedProducts.isEmpty) {
      emit(FavouritesNoData(favourites: updatedFavourites));
    } else {
      emit(
        FavouritesLoaded(
          products: updatedProducts,
          favourites: updatedFavourites,
        ),
      );
    }

    final result =
    await productRepository.toggleFavouriteProduct(productId);

    result.fold(
          (failure) {
        final rollbackFavourites = Set<int>.from(state.favourites);
        final rollbackProducts = List<Product>.from(updatedProducts);

        if (wasFavourite) {
          rollbackFavourites.add(productId);
        } else {
          rollbackFavourites.remove(productId);
          rollbackProducts.removeWhere((p) => p.id == productId);
        }

        emit(
          FavouritesLoaded(
            products: rollbackProducts,
            favourites: rollbackFavourites,
          ),
        );
      },
          (_) {},
    );
  }


  Future<void> getProducts() async {
    emit(FavouritesLoading(favourites: state.favourites));
    Either<Failure, List<Product>> products = await productRepository
        .getFavouriteProducts();
    products.fold(
      (failure) {
        emit(
          FavouritesError(
            message: failure.message,
            favourites: state.favourites,
          ),
        );
      },
      (products) {
        if (products.isEmpty) {
          emit(FavouritesNoData(favourites: state.favourites));
        } else {
          emit(
            FavouritesLoaded(
              products: products,
              favourites: products.map((product) => product.id).toSet(),
            ),
          );
        }
      },
    );
  }

  bool isFavourite(int productId) => state.favourites.contains(productId);
}
