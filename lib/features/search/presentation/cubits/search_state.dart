part of 'search_cubit.dart';

@immutable
sealed class SearchState {}

final class SearchLoading extends SearchState {}

final class SearchLoaded extends SearchState {
  final List<Product> products;

  SearchLoaded({required this.products});
}

final class SearchEmptySearchbar extends SearchState {}

final class SearchNoData extends SearchState {}

final class SearchError extends SearchState {
  final String message;

  SearchError({required this.message});
}
