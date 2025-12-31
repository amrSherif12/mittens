import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/core/routes.dart';
import 'package:mittens/features/favourites/presentation/cubits/favourites_cubit.dart';
import 'package:mittens/features/home/domain/entities/product.dart';
import 'package:mittens/presentation/pages/product_page.dart';
import 'package:mittens/presentation/widgets/shimmering_network_image.dart';
import 'package:shimmer/shimmer.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.product,
          arguments: ProductPage(product: product),
        );
      },
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width / 2 - 10,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShimmerNetworkImage(imageUrl: product.img),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    product.name,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                BlocBuilder<FavouritesCubit, FavouritesState>(
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: () {
                        BlocProvider.of<FavouritesCubit>(
                          context,
                        ).toggleProduct(product.id);
                      },
                      child: Icon(
                        BlocProvider.of<FavouritesCubit>(
                              context,
                            ).isFavourite(product.id)
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 18,
                        color: Colors.grey[800],
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${product.price}\$',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                if (product.discount > 0)
                  Text(
                    '${product.discount * 10 * product.price}\$ -${product.discount * 10}%',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.red[700],
                      decorationColor: Colors.red[700],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              height: 25,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: .5),
                borderRadius: BorderRadius.circular(1),
              ),
              child: Center(
                child: const Text(
                  "ADD TO CART",
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
