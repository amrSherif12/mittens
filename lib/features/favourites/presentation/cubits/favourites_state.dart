part of 'favourites_cubit.dart';

@immutable
sealed class FavouritesState {
  final Set<int> favourites;

  const FavouritesState({required this.favourites});
}

final class FavouritesLoading extends FavouritesState {
  const FavouritesLoading({required super.favourites});
}

final class FavouritesLoaded extends FavouritesState {
  final List<Product> products;

  const FavouritesLoaded({required this.products, required super.favourites});
}

final class FavouritesNoData extends FavouritesState {
  const FavouritesNoData({required super.favourites});
}

final class FavouritesError extends FavouritesState {
  final String message;

  const FavouritesError({required this.message, required super.favourites});
}
