import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/search/presentation/cubits/search_cubit.dart';
import 'package:mittens/features/search/presentation/widgets/filters_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/custom_error_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/loading_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/no_data_widget.dart';

import '../../../../presentation/widgets/product_card.dart';
import '../../domain/entities/filters.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late Filters filters;
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    filters = Filters();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SearchCubit>().search(filters);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: [
        Padding(
          padding: const EdgeInsets.all(15),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xF5ECECEC),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: TextField(
                controller: controller,
                onChanged: (query) {
                  filters = filters.copyWith(query: query);
                  BlocProvider.of<SearchCubit>(context).search(filters);
                },
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  hintText: 'Search products',
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.grey.shade700),
                  suffixIcon: IconButton(
                    onPressed: () => showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.white,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(10),
                        ),
                      ),
                      builder: (BuildContext _) {
                        final searchCubit = BlocProvider.of<SearchCubit>(
                          context,
                        );
                        return Padding(
                          padding: MediaQuery.of(context).viewInsets,
                          child: FiltersWidget(
                            filters: filters,
                            onApply: (newFilters) {
                              filters = newFilters;
                              searchCubit.search(filters);
                              Navigator.pop(context);
                            },
                          ),
                        );
                      },
                    ),
                    icon: Icon(Icons.tune_rounded, color: Colors.grey.shade700),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 13),
                ),
              ),
            ),
          ),
        ),
        BlocBuilder<SearchCubit, SearchState>(
          builder: (context, state) {
            final screenHeight = MediaQuery.of(context).size.height;

            if (state is SearchLoaded) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.5,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) =>
                      ProductCard(product: state.products[index]),
                ),
              );
            }

            if (state is SearchEmptySearchbar) {
              return SizedBox(
                height: screenHeight * 0.6,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 100,
                        child: Image.asset('assets/imgs/search.png'),
                      ),
                      const SizedBox(height: 20),
                      const Text('Search a product.', style: TextStyle(fontSize: 28)),
                    ],
                  ),
                ),
              );
            }

            if (state is SearchNoData) {
              return SizedBox(
                height: screenHeight * 0.6,
                child: Center(
                  child: NoDataWidget(
                    img: 'search',
                    message: 'No products found.',
                  ),
                ),
              );
            }

            if (state is SearchError) {
              return SizedBox(
                height: screenHeight * 0.6,
                child: Center(
                  child: CustomErrorWidget(
                    errorString: state.message,
                    onRetry: () {
                      context.read<SearchCubit>().search(filters);
                    },
                  ),
                ),
              );
            }
            return SizedBox(
              height: screenHeight * 0.6,
              child: const Center(child: LoadingWidget()),
            );
          },
        ),
      ],
    );
  }
}
