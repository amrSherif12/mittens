import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:mittens/features/cart/presentation/widgets/cart_card.dart';
import 'package:mittens/features/orders/domain/entities/order.dart';
import 'package:mittens/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:mittens/presentation/widgets/placeholders/loading_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/no_data_widget.dart';
import 'package:mittens/presentation/widgets/snack_bar_builder.dart';

import '../../../../presentation/widgets/placeholders/custom_error_widget.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartCubit>().getCartItems();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartCubit, CartState>(
      listener: (context, state) {
        if (state is CartLoaded && state.message != null)
          snackBarBuilder(context, state.message!);
      },
      builder: (context, state) {
        if (state is CartLoaded) {
          return Column(
            children: [
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 15, bottom: 8),
                      child: Center(
                        child: Text('Cart', style: TextStyle(fontSize: 27)),
                      ),
                    ),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: state.cartItems.length,
                      itemBuilder: (context, index) => Column(
                        children: [
                          const SizedBox(height: 5),
                          CartCard(cart: state.cartItems[index]),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                color: Colors.white,
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 15,
                  ),
                  child: Column(
                    children: [
                      if (state.totalDiscount > 0)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Discount',
                              style: TextStyle(
                                color: Colors.red[700],
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              '-${state.totalDiscount.toString()}\$',
                              style: TextStyle(
                                color: Colors.red[700],
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Amount to be paid',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                          Text(
                            '${state.total - state.totalDiscount}\$',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: BlocListener<OrdersCubit, OrdersState>(
                          listener: (context, state) {
                            if (state is OrdersError) {
                              snackBarBuilder(context, state.message);
                            }
                            if (state is OrdersMessage) {
                              snackBarBuilder(context, state.message);
                            }
                          },
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade900,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              elevation: 2,
                            ),
                            onPressed: () {
                              BlocProvider.of<OrdersCubit>(context).addOrder(
                                Order(
                                  items: state.cartItems,
                                  address: '',
                                  status: 'pending',
                                  orderDate: DateTime.now(),
                                ),
                              );
                            },
                            child: const Text(
                              'Make Order',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        } else if (state is CartError) {
          return CustomErrorWidget(
            errorString: state.message,
            onRetry: () {
              BlocProvider.of<CartCubit>(context).getCartItems();
            },
          );
        } else if (state is CartNoData) {
          return NoDataWidget(
            img: 'cart',
            message: 'You have nothing in the cart.',
          );
        } else {
          return LoadingWidget();
        }
      },
    );
  }
}
