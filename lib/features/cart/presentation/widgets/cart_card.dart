import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/cart/domain/entities/cart.dart';
import 'package:mittens/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:mittens/features/cart/presentation/widgets/quantity_button.dart';

import '../../../../core/routes.dart';
import '../../../../presentation/pages/product_page.dart';

class CartCard extends StatelessWidget {
  final Cart cart;

  const CartCard({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final product = cart.product;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.product,
          arguments: ProductPage(product: product),
        );
      },
      child: Container(
        height: 130,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: Image.network(
                product.img,
                width: 80,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              product.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, size: 20),
                            onPressed: () {
                              context.read<CartCubit>().deleteCartItem(
                                cart.id!,
                              );
                            },
                          ),
                        ],
                      ),
                      Text(
                        'Size: ${cart.size}  •  Color: ${cart.color}',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${product.price}\$',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (product.discount > 0)
                            Text(
                              '${((product.price * cart.amount) - (product.discount * product.price) * cart.amount).toInt()}\$ -${(product.discount * 100).toInt()}%',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.red[700],
                                decorationColor: Colors.red[700],
                              ),
                            ),
                        ],
                      ),
                      Row(
                        children: [
                          QuantityButton(
                            icon: Icons.remove,
                            onTap: () {
                              if (cart.amount > 1) {
                                context.read<CartCubit>().updateCartItem(
                                  cart.id!,
                                  cart.amount - 1,
                                );
                              }
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              cart.amount.toString(),
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          QuantityButton(
                            icon: Icons.add,
                            onTap: () {
                              context.read<CartCubit>().updateCartItem(
                                cart.id!,
                                cart.amount + 1,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
