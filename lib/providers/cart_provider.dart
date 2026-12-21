
import 'package:flutter/foundation.dart';

import '../models/cart_model.dart';
import '../models/food_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  // Get all cart items
  List<CartItem> get items => List.unmodifiable(_items);

  // Get total number of food items
  int get itemCount {
    return _items.fold(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  // Calculate total cart price
  double get totalPrice {
    return _items.fold(
      0.0,
      (sum, item) => sum + item.lineTotal,
    );
  }

  // Add food to cart
  void add(FoodModel food) {
    final index = _items.indexWhere(
      (item) => item.food.id == food.id,
    );

    if (index >= 0) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + 1,
      );
    } else {
      _items.add(CartItem(food: food));
    }

    notifyListeners();
  }

  // Decrease food quantity
  void decreaseQuantity(String foodId) {
    final index = _items.indexWhere(
      (item) => item.food.id == foodId,
    );

    if (index < 0) return;

    if (_items[index].quantity > 1) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity - 1,
      );
    } else {
      _items.removeAt(index);
    }

    notifyListeners();
  }

  // Remove food from cart
  void remove(String foodId) {
    _items.removeWhere(
      (item) => item.food.id == foodId,
    );

    notifyListeners();
  }

  // Clear the entire cart
  void clear() {
    _items.clear();
    notifyListeners();
  }
}

