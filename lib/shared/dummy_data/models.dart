class Product {
  final String id;
  final String name;
  final String imagePath;
  final double price;
  final double rating;
  final int soldCount;
  final String category;
  final bool isSpecialOffer;
  final double? specialOfferPercentage;

  const Product({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.rating,
    required this.soldCount,
    required this.category,
    this.isSpecialOffer = false,
    this.specialOfferPercentage,
  });

  // --- NEW: Convert Product to JSON (To Save it) ---
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imagePath': imagePath,
      'price': price,
      'rating': rating,
      'soldCount': soldCount,
      'category': category,
      'isSpecialOffer': isSpecialOffer,
      'specialOfferPercentage': specialOfferPercentage,
    };
  }

  // --- NEW: Convert JSON back to Product (To Load it) ---
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      imagePath: json['imagePath'],
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      soldCount: json['soldCount'] ?? 0,
      category: json['category'] ?? '',
      isSpecialOffer: json['isSpecialOffer'] ?? false,
      specialOfferPercentage: json['specialOfferPercentage'] != null 
          ? (json['specialOfferPercentage']).toDouble() 
          : null,
    );
  }
}

class User {
  final String id;
  final String name;
  final String email;

  const User({
    required this.id,
    required this.name,
    required this.email,
  });
}

class CartItem {
  final String id;
  final Product product;
  int quantity;

  CartItem({
    required this.id,
    required this.product,
    this.quantity = 1,
  });

  // --- NEW: Convert CartItem to JSON ---
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product': product.toJson(),
      'quantity': quantity,
    };
  }

  // --- NEW: Convert JSON back to CartItem ---
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      product: Product.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
    );
  }
}
