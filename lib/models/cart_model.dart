
import 'food_model.dart';

class CartItem {
  final FoodModel food;
  final int quantity;

  const CartItem({
    required this.food,
    this.quantity = 1,
  });

  // Calculate the total price of this food item
  double get lineTotal => food.price * quantity;

  // Create an updated cart item
  CartItem copyWith({
    int? quantity,
  }) {
    return CartItem(
      food: food,
      quantity: quantity ?? this.quantity,
    );
  }
}

