import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mittens/features/orders/presentation/cubits/orders_cubit.dart';
import 'package:mittens/features/orders/presentation/widgets/order_card.dart';
import 'package:mittens/presentation/widgets/placeholders/custom_error_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/loading_widget.dart';
import 'package:mittens/presentation/widgets/placeholders/no_data_widget.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  void initState() {
    BlocProvider.of<OrdersCubit>(context).getOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_rounded, color: Colors.grey[600]),
        ),
        title: Text('Orders', style: TextStyle(fontSize: 19)),
      ),
      body: BlocBuilder<OrdersCubit, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoaded) {
            return ListView.builder(
              itemCount: state.orders.length,
              itemBuilder: (context, index) {
                return OrderCard(order: state.orders[index]);
              },
            );
          } else if (state is OrdersError) {
            return CustomErrorWidget(
              errorString: state.message,
              onRetry: BlocProvider.of<OrdersCubit>(context).getOrders,
            );
          } else if (state is OrdersNoData) {
            return NoDataWidget(
              img: 'order',
              message: 'You haven\'t made any orders yet',
            );
          } else {
            return LoadingWidget();
          }
        },
      ),
    );
  }
}
