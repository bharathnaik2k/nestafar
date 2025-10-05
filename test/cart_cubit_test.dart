import 'package:flutter_test/flutter_test.dart';
import 'package:nestafar/bloc/cart/cart_cubit.dart';
import 'package:nestafar/models/menu_item.dart';

void main() {
  group('CartCubit', () {
    late CartCubit cubit;
    final sample = MenuItem(
        id: 'm1', name: 'Test', description: 'desc', price: 10.0, imageUrl: '');

    setUp(() {
      cubit = CartCubit();
    });

    test('initial state has empty items', () {
      expect(cubit.state.items, isEmpty);
      expect(cubit.state.total, 0);
    });

    test('addItem increases quantity and total', () {
      cubit.addItem(sample);
      expect(cubit.state.items.length, 1);
      expect(cubit.state.items.first.quantity, 1);
      expect(cubit.state.total, 10.0);

      cubit.addItem(sample);
      expect(cubit.state.items.first.quantity, 2);
      expect(cubit.state.total, 20.0);
    });

    test('removeItem decreases quantity and removes when zero', () {
      cubit.addItem(sample);
      cubit.addItem(sample);
      expect(cubit.state.items.first.quantity, 2);

      cubit.removeItem(sample);
      expect(cubit.state.items.first.quantity, 1);

      cubit.removeItem(sample);
      expect(cubit.state.items, isEmpty);
    });

    test('checkout on empty cart sets error', () {
      cubit.checkout();
      expect(cubit.state.error, isNotNull);
    });

    test('checkout clears cart when items present', () {
      cubit.addItem(sample);
      cubit.checkout();
      expect(cubit.state.items, isEmpty);
    });
  });
}
