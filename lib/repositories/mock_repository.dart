import 'dart:math';

import '../core/errors.dart';
import '../models/menu_item.dart';
import '../models/restaurant.dart';

class MockRepository {
  Future<List<Restaurant>> fetchRestaurants({int delayMillis = 800}) async {
    await Future.delayed(Duration(milliseconds: delayMillis));
    if (Random().nextInt(10) == 0) {
      throw RepositoryException(
        'Failed to load restaurants. Please try again',
      );
    }

    final pizzaMenu = [
      MenuItem(
          id: 'p1',
          name: 'Pizza One',
          description: 'Classic cheese & tomato',
          price: 3.59,
          imageUrl:
              'https://media.istockphoto.com/id/1442417585/photo/person-getting-a-piece-of-cheesy-pepperoni-pizza.jpg?s=612x612&w=0&k=20&c=k60TjxKIOIxJpd4F4yLMVjsniB4W1BpEV4Mi_nb4uJU='),
      MenuItem(
          id: 'p2',
          name: 'Pizza Two',
          description: 'cheese',
          price: 8.23,
          imageUrl:
              'https://media.istockphoto.com/id/1048400936/photo/whole-italian-pizza-on-wooden-table-with-ingredients.jpg?s=612x612&w=0&k=20&c=_1GwSXSjFeC06w3MziyeqRk5Lx-FMXUZzCpxEOoHyzQ='),
      MenuItem(
          id: 'p3',
          name: 'Pizza Three',
          description: 'Veggies & cheese',
          price: 7.46,
          imageUrl:
              'https://media.istockphoto.com/id/938742222/photo/cheesy-pepperoni-pizza.jpg?s=612x612&w=0&k=20&c=D1z4xPCs-qQIZyUqRcHrnsJSJy_YbUD9udOrXpilNpI='),
    ];

    final burgerMenu = [
      MenuItem(
          id: 'b1',
          name: 'Burger',
          description: 'cheese',
          price: 5.44,
          imageUrl:
              'https://media.istockphoto.com/id/1309352410/photo/cheeseburger-with-tomato-and-lettuce-on-wooden-board.jpg?s=612x612&w=0&k=20&c=lfsA0dHDMQdam2M1yvva0_RXfjAyp4gyLtx4YUJmXgg='),
      MenuItem(
          id: 'b2',
          name: 'Veg Burger',
          description: 'Veg',
          price: 4.93,
          imageUrl:
              'https://media.istockphoto.com/id/840902892/photo/burger-isolated-on-white.jpg?s=612x612&w=0&k=20&c=QhBjklDI7l_Q2kvRmUuF5SoVaUHHjIMxioIvSegKV4o='),
    ];

    final kfcMenu = [
      MenuItem(
          id: 's1',
          name: 'California Roll',
          description: 'avocado',
          price: 4.95,
          imageUrl:
              'https://thumbs.dreamstime.com/b/minsk-belarus-december-black-background-night-lots-hot-wings-strips-kfc-chicken-kentucky-fried-fast-food-bucket-263122568.jpg'),
      MenuItem(
          id: 's2',
          name: 'Salmon aa',
          description: 'Fresh salmon',
          price: 12.00,
          imageUrl:
              'https://t4.ftcdn.net/jpg/04/27/28/85/360_F_427288531_DmT3TyyxhwfoVAPHcFiAcky4Mit9cypf.jpg'),
    ];

    return [
      Restaurant(
          id: 'r1',
          name: 'Pizza',
          imageUrl:
              'https://media.istockphoto.com/id/1171008705/photo/italian-pizza-margherita.jpg?s=612x612&w=0&k=20&c=J1i7bbbex7tk3FXs8W-hd9Yf9ZxnsE5C36O92Z3zcoM=',
          address: 'MG Road',
          rating: 4.5,
          menu: pizzaMenu),
      Restaurant(
          id: 'r2',
          name: 'Burger',
          imageUrl:
              'https://media.istockphoto.com/id/1309352410/photo/cheeseburger-with-tomato-and-lettuce-on-wooden-board.jpg?s=612x612&w=0&k=20&c=lfsA0dHDMQdam2M1yvva0_RXfjAyp4gyLtx4YUJmXgg=',
          address: '4th Street',
          rating: 1.2,
          menu: burgerMenu),
      Restaurant(
          id: 'r3',
          name: 'KFC World',
          imageUrl:
              'https://media.istockphoto.com/id/458095847/photo/kfc.jpg?s=612x612&w=0&k=20&c=wR0P4kMCYxThYtrwBvdyGJrqTs-2WwSRP6jzMlXTHRk=',
          address: 'RJ Nagar',
          rating: 1.7,
          menu: kfcMenu),
    ];
  }
}
