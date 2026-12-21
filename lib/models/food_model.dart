
class FoodModel {
  final String id;
  final String name;
  final String description;
  final String image;
  final double price;

  const FoodModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
  });

  // Convert food details into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'price': price,
    };
  }

  // Create a food object from JSON
  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      price: (json['price'] as num).toDouble(),
    );
  }
}

