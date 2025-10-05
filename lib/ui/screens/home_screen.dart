import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafar/ui/utils/app_colors.dart';

import '../../bloc/cart/cart_cubit.dart';
import '../../bloc/restaurant/restaurant_bloc.dart';
import '../../bloc/restaurant/restaurant_event.dart';
import '../../bloc/restaurant/restaurant_state.dart';
import '../../ui/widgets/restaurant_card.dart';
import 'cart_screen.dart';
import 'restaurant_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartCubit>();
    final itemCount = cart.state.items.fold<int>(0, (p, e) => p + e.quantity);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.greyColor,
        title: Text('Local Restaurants'),
        actions: [
          IconButton(
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart),
                if (itemCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: CircleAvatar(
                      radius: 6,
                      backgroundColor: AppColors.redColor,
                      child: Center(
                        child: Text(
                          itemCount.toString(),
                          style: TextStyle(
                            fontSize: 8,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: () => Navigator.pushNamed(context, CartScreen.routeName),
          )
        ],
      ),
      body: BlocBuilder<RestaurantBloc, RestaurantState>(
        builder: (context, state) {
          if (state is RestaurantLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is RestaurantError) {
            return ErrorView(
              message: state.message,
              onRetry: () => context.read<RestaurantBloc>().add(
                    LoadRestaurants(),
                  ),
            );
          } else if (state is RestaurantLoaded) {
            return ListView.separated(
              padding: EdgeInsets.all(12),
              itemCount: state.restaurants.length,
              separatorBuilder: (_, __) => SizedBox(height: 8),
              itemBuilder: (_, idx) {
                final ress = state.restaurants[idx];
                return RestaurantCard(
                  restaurant: ress,
                  onTap: () => Navigator.pushNamed(
                      context, RestaurantScreen.routeName,
                      arguments: ress),
                );
              },
            );
          } else {
            return Center(
              child: Text('Welcome'),
            );
          }
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting")
        ],
        backgroundColor: AppColors.greyColor,
      ),
    );
  }
}

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const ErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: Icon(Icons.refresh),
              label: Text('Retry'),
            )
          ],
        ),
      ),
    );
  }
}
