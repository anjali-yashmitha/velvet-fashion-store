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
}
