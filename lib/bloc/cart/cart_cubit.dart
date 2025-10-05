import 'package:bloc/bloc.dart';

import '../../models/cart_item.dart';
import '../../models/menu_item.dart';

class CartState {
  final List<CartItem> items;
  final String? error;

  double get total => items.fold(0, (p, e) => p + e.item.price * e.quantity);

  CartState({required this.items, this.error});

  CartState copyWith({List<CartItem>? items, String? error}) => CartState(
        items: items ?? this.items,
        error: error,
      );
}

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState(items: []));

  void addItem(MenuItem item) {
    final idx = state.items.indexWhere((c) => c.item.id == item.id);
    final newItems = List<CartItem>.from(state.items);
    if (idx >= 0) {
      final updated =
          newItems[idx].copyWith(quantity: newItems[idx].quantity + 1);
      newItems[idx] = updated;
    } else {
      newItems.add(CartItem(item: item, quantity: 1));
    }
    emit(state.copyWith(items: newItems));
  }

  void removeItem(MenuItem item) {
    final idx = state.items.indexWhere((c) => c.item.id == item.id);
    if (idx == -1) return;
    final newItems = List<CartItem>.from(state.items);
    final current = newItems[idx];
    if (current.quantity > 1) {
      newItems[idx] = current.copyWith(quantity: current.quantity - 1);
    } else {
      newItems.removeAt(idx);
    }
    emit(state.copyWith(items: newItems));
  }

  void clearCart() => emit(CartState(items: []));

  void checkout() {
    if (state.items.isEmpty) {
      emit(state.copyWith(error: 'Cart is empty. Add items before checkout.'));
      Future.delayed(
          Duration(milliseconds: 50), () => emit(state.copyWith(error: null)));
      return;
    }
    clearCart();
  }
}
