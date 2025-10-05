import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafar/ui/utils/app_colors.dart';

import '../../bloc/cart/cart_cubit.dart';
import '../../models/cart_item.dart';
import 'order_success_screen.dart';

class CartScreen extends StatelessWidget {
  static const routeName = '/cart';
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.watch<CartCubit>();
    final state = cartCubit.state;
    return Scaffold(
      appBar: AppBar(
        title: Text('Cart'),
        backgroundColor: AppColors.litegreenColor,
      ),
      body: Column(
        children: [
          if (state.error != null)
            Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                state.error!,
                style: TextStyle(color: AppColors.redColor),
              ),
            ),
          Expanded(
            child: state.items.isEmpty
                ? Center(child: Text('Cart is empty.'))
                : ListView.separated(
                    itemBuilder: (_, idx) {
                      final CartItem c = state.items[idx];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          child: ListTile(
                            leading: SizedBox(
                              height: 50,
                              width: 50,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: Image.network(
                                  c.item.imageUrl,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            title: Text(c.item.name),
                            subtitle: Text('Qty: ${c.quantity}'),
                            trailing: Text(
                                '₹${(c.item.price * c.quantity).toStringAsFixed(2)}'),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => Divider(),
                    itemCount: state.items.length,
                  ),
          ),
          if (state.items.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                margin: EdgeInsets.all(2),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.liteRedColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total',
                            style: Theme.of(context).textTheme.titleMedium),
                        Text('₹${state.total.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.titleMedium),
                      ],
                    ),
                    SizedBox(height: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        cartCubit.checkout();
                        if (cartCubit.state.items.isEmpty) {
                          Navigator.pushReplacementNamed(
                            context,
                            OrderSuccessScreen.routeName,
                          );
                        }
                      },
                      child: SizedBox(
                        width: double.infinity,
                        child: Center(
                          child: Text('Place Order'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
        ],
      ),
    );
  }
}
