import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/favourites/presentation/cubits/favourites_cubit.dart';
import 'package:mittens/presentation/widgets/placeholders/no_data_widget.dart';

import '../../../../presentation/widgets/placeholders/custom_error_widget.dart';
import '../../../../presentation/widgets/placeholders/loading_widget.dart';
import '../../../../presentation/widgets/product_card.dart';

class FavouritesPage extends StatefulWidget {
  const FavouritesPage({super.key});

  @override
  State<FavouritesPage> createState() => _FavouritesPageState();
}

class _FavouritesPageState extends State<FavouritesPage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavouritesCubit, FavouritesState>(
      builder: (context, state) {
        if (state is FavouritesLoaded) {
          return ListView(
            physics: BouncingScrollPhysics(),
            children: [
              SizedBox(height: 20),
              Center(child: Text('Favourites', style: TextStyle(fontSize: 27))),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: state.products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.5,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) =>
                      ProductCard(product: state.products[index]),
                ),
              ),
              SizedBox(height: 10),
            ],
          );
        } else if (state is FavouritesNoData) {
          return NoDataWidget(
            img: 'favourite',
            message: 'Your favourites list is empty.',
          );
        } else if (state is FavouritesError) {
          return CustomErrorWidget(
            errorString: state.message,
            onRetry: () {
              BlocProvider.of<FavouritesCubit>(context).getProducts();
            },
          );
        } else {
          return LoadingWidget();
        }
      },
    );
  }
}
