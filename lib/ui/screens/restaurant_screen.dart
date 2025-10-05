import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafar/models/cart_item.dart';
import 'package:nestafar/ui/utils/app_colors.dart';

import '../../bloc/cart/cart_cubit.dart';
import '../../models/restaurant.dart';
import '../widgets/menu_item_tile.dart';

class RestaurantScreen extends StatelessWidget {
  static const routeName = '/restaurant';
  final Restaurant restaurant;
  const RestaurantScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.watch<CartCubit>();
    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant.name),
        backgroundColor: AppColors.greyColor,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.liteRedColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                SizedBox(
                  height: 50,
                  width: 50,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.network(
                      restaurant.imageUrl,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(restaurant.name,
                          style: Theme.of(context).textTheme.titleLarge),
                      Text(restaurant.address),
                      Row(
                        children: [
                          Icon(Icons.star, size: 16),
                          SizedBox(width: 6),
                          Text('${restaurant.rating}')
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(),
          Expanded(
            child: ListView.separated(
              itemBuilder: (_, idx) {
                final menu = restaurant.menu[idx];
                final cartItem = cartCubit.state.items.firstWhere(
                    (c) => c.item.id == menu.id,
                    orElse: () => CartItem(item: menu, quantity: 0));
                return MenuItemTile(
                  item: menu,
                  quantity: cartItem.quantity,
                  onAdd: () => context.read<CartCubit>().addItem(menu),
                  onRemove: cartItem.quantity > 0
                      ? () => context.read<CartCubit>().removeItem(menu)
                      : null,
                );
              },
              separatorBuilder: (_, __) => Divider(),
              itemCount: restaurant.menu.length,
            ),
          ),
          Container(
            margin: EdgeInsets.all(8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.litegreenColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Total: ₹${cartCubit.state.total.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/cart'),
                    child: Text('View Cart'),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
