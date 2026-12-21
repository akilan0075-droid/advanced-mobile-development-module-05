
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/food_model.dart';
import '../providers/cart_provider.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  static const List<FoodModel> foods = [
    FoodModel(
      id: '1',
      name: 'Chicken Biryani',
      description: 'Delicious spicy chicken biryani',
      image: 'assets/images/biryani.jpg',
      price: 180,
    ),
    FoodModel(
      id: '2',
      name: 'Burger',
      description: 'Fresh cheese burger',
      image: 'assets/images/burger.jpg',
      price: 120,
    ),
    FoodModel(
      id: '3',
      name: 'Pizza',
      description: 'Cheesy vegetable pizza',
      image: 'assets/images/pizza.jpg',
      price: 250,
    ),
    FoodModel(
      id: '4',
      name: 'Sandwich',
      description: 'Grilled vegetable sandwich',
      image: 'assets/images/sandwich.jpg',
      price: 100,
    ),
    FoodModel(
      id: '5',
      name: 'Fried Rice',
      description: 'Tasty fried rice',
      image: 'assets/images/fried_rice.jpg',
      price: 150,
    ),
    FoodModel(
      id: '6',
      name: 'Noodles',
      description: 'Hot vegetable noodles',
      image: 'assets/images/noodles.jpg',
      price: 130,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Menu'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: foods.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.70,
        ),

        itemBuilder: (context, index) {
          final food = foods[index];

          return Card(
            elevation: 3,
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SizedBox(
                    width: double.infinity,
                    child: Image.asset(
                      food.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.fastfood,
                            size: 50,
                            color: Colors.deepOrange,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        food.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        food.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '₹${food.price.toStringAsFixed(0)}',
                            style: const TextStyle(
                              color: Colors.deepOrange,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.add_shopping_cart,
                              color: Colors.deepOrange,
                            ),
                            onPressed: () {
                              context
                                  .read<CartProvider>()
                                  .add(food);

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${food.name} added to cart!',
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

