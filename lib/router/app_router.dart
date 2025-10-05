import 'package:flutter/material.dart';

import '../models/restaurant.dart';
import '../ui/screens/cart_screen.dart';
import '../ui/screens/home_screen.dart';
import '../ui/screens/order_success_screen.dart';
import '../ui/screens/restaurant_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => HomeScreen(),
        );
      case RestaurantScreen.routeName:
        final restaurant = settings.arguments as Restaurant;
        return MaterialPageRoute(
          builder: (_) => RestaurantScreen(restaurant: restaurant),
        );
      case CartScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => CartScreen(),
        );
      case OrderSuccessScreen.routeName:
        return MaterialPageRoute(
          builder: (_) => OrderSuccessScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Unknown route:${settings.name}'),
            ),
          ),
        );
    }
  }
}
