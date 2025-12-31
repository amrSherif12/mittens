import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/core/utils/debouncer.dart';
import 'package:mittens/features/home/domain/entities/product.dart';
import 'package:mittens/features/home/domain/repositories/products_repository.dart';
import 'package:mittens/features/search/domain/entities/filters.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final Debouncer _debouncer = Debouncer(milliseconds: 300);
  final ProductRepository productRepository;
  SearchCubit({required this.productRepository})
    : super(SearchEmptySearchbar());

  void search(Filters filters) {
    if (filters.query.isEmpty) {
      emit(SearchEmptySearchbar());
      _debouncer.cancel();
      return;
    }
    _debouncer.run(() async {
      emit(SearchLoading());
      Either<Failure, List<Product>> products = await productRepository
          .searchProducts(filters);
      products.fold((failure) => emit(SearchError(message: failure.message)), (
        products,
      ) {
        if (products.isEmpty) {
          emit(SearchNoData());
        } else {
          emit(SearchLoaded(products: products));
        }
      });
    });
  }
}
