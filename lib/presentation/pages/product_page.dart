import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/core/string_constants.dart';
import 'package:mittens/features/cart/domain/entities/cart.dart';
import 'package:mittens/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:mittens/features/favourites/presentation/cubits/favourites_cubit.dart';
import 'package:mittens/features/home/domain/entities/product.dart';

import '../app/utils.dart';
import '../widgets/snack_bar_builder.dart';

class ProductPage extends StatefulWidget {
  final Product product;

  const ProductPage({super.key, required this.product});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  String selectedSize = '';
  String selectedColor = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: MediaQuery.sizeOf(context).height / 3 * 2,
              child: Stack(
                children: [
                  SizedBox(height: MediaQuery.sizeOf(context).height / 3 * 2, child: Image.network(widget.product.img, fit: BoxFit.fitHeight)),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: Icon(Icons.close, color: Colors.black),
                          ),
                          BlocBuilder<FavouritesCubit, FavouritesState>(
                            builder: (context, state) {
                              if (BlocProvider.of<FavouritesCubit>(
                                context,
                              ).isFavourite(widget.product.id)) {
                                return IconButton(
                                  onPressed: () {
                                    BlocProvider.of<FavouritesCubit>(
                                      context,
                                    ).toggleProduct(widget.product.id);
                                  },
                                  icon: Icon(
                                    Icons.favorite_rounded,
                                    color: Colors.red[700],
                                  ),
                                );
                              } else {
                                return IconButton(
                                  onPressed: () {
                                    BlocProvider.of<FavouritesCubit>(context).toggleProduct(widget.product.id);
                                  },
                                  icon: Icon(
                                    Icons.favorite_outline_rounded,
                                    color: Colors.black,
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '${widget.product.price}\$',
                        style: TextStyle(
                          fontSize: 18,
                          color: widget.product.discount > 0
                              ? Colors.black54
                              : Colors.black,
                          decoration: widget.product.discount > 0
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (widget.product.discount > 0)
                        Text(
                          '${(widget.product.price * (1 - widget.product.discount)).toStringAsFixed(2)}\$ -${(widget.product.discount * 10).toStringAsFixed(0)}%',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.red[700],
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  Text('Size:', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),

                  Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 7,
                    runSpacing: 10,
                    children: StringConstants.sizes.map((size) {
                      final isSelected = selectedSize == size;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedSize = size;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.grey.shade900
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.grey.shade900
                                  : Colors.grey.shade500,
                            ),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(
                              fontSize: 14,
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 30),
                  Text('Color:', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: widget.product.colors.map((hex) {
                      final Color color = hexToColor(hex);
                      final bool isSelected = selectedColor == hex;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedColor = hex;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOut,
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: color,
                            border: Border.all(
                              color: isSelected
                                  ? Colors.black
                                  : Colors.grey.shade400,
                              width: isSelected ? 1 : 0,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    ),
                                  ]
                                : [],
                          ),
                          child: AnimatedScale(
                            scale: isSelected ? 1.15 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            child: isSelected
                                ? Icon(
                                    Icons.check,
                                    size: 16,
                                    color: color.computeLuminance() > 0.5
                                        ? Colors.black
                                        : Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 30),

                  SafeArea(
                    top: false,
                    child: SizedBox(
                      width: double.infinity,
                      child: BlocListener<CartCubit, CartState>(
                        listener: (context, state) {
                          if (state is CartError) {
                            snackBarBuilder(context, state.message);
                          }
                          if (state is CartMessage) {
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
                            BlocProvider.of<CartCubit>(context).addCartItem(
                              Cart(
                                product: widget.product,
                                size: selectedSize,
                                amount: 1,
                                color: selectedColor,
                              ),
                            );
                          },
                          child: const Text(
                            'Add To Cart',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
