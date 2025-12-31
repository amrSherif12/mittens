import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart' hide Order;
import 'package:meta/meta.dart';
import 'package:mittens/core/errors/failures.dart';
import 'package:mittens/features/cart/domain/repositories/cart_repository.dart';
import 'package:mittens/features/cart/domain/usecases/add_cart_item.dart';
import 'package:mittens/features/cart/domain/usecases/update_cart_item_amount.dart';

import '../../domain/entities/cart.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository cartRepository;
  final UpdateCartItemUseCase updateCartItemUseCase;
  final AddCartItemUseCase addCartItemUseCase;

  CartCubit({
    required this.cartRepository,
    required this.updateCartItemUseCase,
    required this.addCartItemUseCase,
  }) : super(CartLoading());

  Future<void> addCartItem(Cart cart) async {
    Either<Failure, Unit> response = await addCartItemUseCase(cart);
    response.fold(
      (failure) => emit(CartError(message: failure.message)),
      (unit) => emit(CartMessage(message: 'Item added to cart')),
    );
  }

  Future<void> getCartItems() async {
    emit(CartLoading());
    Either<Failure, List<Cart>> cartItems = await cartRepository.getCartItems();
    cartItems.fold((failure) => emit(CartError(message: failure.message)), (
      cartItems,
    ) {
      if (cartItems.isEmpty) {
        emit(CartNoData());
      } else {
        emit(_cartItemsToState(cartItems));
      }
    });
  }

  Future<void> deleteCartItem(int id) async {
    if (state is! CartLoaded) return;
    Either<Failure, Unit> response = await cartRepository.deleteCartItem(id);
    response.fold(
      (failure) {
        emit(
          _cartItemsToState(
            (state as CartLoaded).cartItems,
            message: failure.message,
          ),
        );
      },
      (unit) {
        List<Cart> newCartItems = List<Cart>.from(
          (state as CartLoaded).cartItems,
        );
        newCartItems.removeWhere((item) => item.id == id);
        emit(_cartItemsToState(newCartItems));
      },
    );
  }

  Future<void> updateCartItem(int id, int amount) async {
    if (state is! CartLoaded) return;
    Either<Failure, Unit> response = await updateCartItemUseCase(id, amount);
    response.fold(
      (failure) {
        emit(
          _cartItemsToState(
            (state as CartLoaded).cartItems,
            message: failure.message,
          ),
        );
      },
      (unit) {
        List<Cart> newCartItems = List<Cart>.from(
          (state as CartLoaded).cartItems,
        );
        newCartItems = newCartItems.map((item) {
          if (item.id == id) return item.copyWith(amount: amount);
          return item;
        }).toList();
        emit(_cartItemsToState(newCartItems));
      },
    );
  }

  CartLoaded _cartItemsToState(List<Cart> items, {String? message}) {
    int total = 0;
    int totalDis = 0;
    for (Cart item in items) {
      total += item.product.price * item.amount;
      totalDis += (item.product.price * item.amount * item.product.discount)
          .toInt();
    }
    return CartLoaded(
      cartItems: items,
      total: total,
      totalDiscount: totalDis,
      message: message,
    );
  }
}
