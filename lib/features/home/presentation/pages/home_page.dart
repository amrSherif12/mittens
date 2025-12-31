import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/home/presentation/cubits/home_cubit.dart';
import 'package:mittens/presentation/widgets/placeholders/custom_error_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/loading_widget.dart';
import 'package:mittens/presentation/widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeCubit>().getProducts();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoaded) {
          return ListView(
            physics: BouncingScrollPhysics(),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text('LOGO', style: TextStyle(fontSize: 40)),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('Top Discounts', style: TextStyle(fontSize: 30)),
                    SizedBox(height: 20),
                  ],
                ),
              ),
              SizedBox(
                height: 320,
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.homeProducts.topDiscounts.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: index == 0 ? 15 : 8,
                        right: index == 3 ? 15 : 8,
                      ),
                      child: ProductCard(
                        product: state.homeProducts.topDiscounts[index],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    Text('Top Sellers', style: TextStyle(fontSize: 30)),
                    SizedBox(height: 20),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: state.homeProducts.topSellers.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.5,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 15,
                      ),
                      itemBuilder: (context, index) => ProductCard(
                        product: state.homeProducts.topSellers[index],
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          );
        } else if (state is HomeError) {
          return CustomErrorWidget(
            errorString: state.message,
            onRetry: () {
              BlocProvider.of<HomeCubit>(context).getProducts();
            },
          );
        } else {
          return LoadingWidget();
        }
      },
    );
  }
}
