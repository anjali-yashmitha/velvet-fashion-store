import 'models.dart';

class DummyData {
  static const List<Product> products = [
    Product(
      id: '1',
      name: 'Long Sleeve Plain Frock',
      imagePath: 'assets/images/casual_frock.png',
      price: 180.0,
      rating: 4.5,
      soldCount: 345,
      category: 'Frocks',
    ),
    Product(
      id: '2',
      name: 'Women\'s Casual Frock',
      imagePath: 'assets/images/casual_frock.png',
      price: 150.0,
      rating: 3.7,
      soldCount: 500,
      category: 'Frocks',
    ),
    Product(
      id: '3',
      name: 'Elegance short Frock',
      imagePath: 'assets/images/casual_frock.png',
      price: 250.0,
      rating: 5.5,
      soldCount: 867,
      category: 'Frocks',
    ),
    Product(
      id: '4',
      name: 'Ladies casual Plain Frock',
      imagePath: 'assets/images/casual_frock.png',
      price: 120.0,
      rating: 3.9,
      soldCount: 670,
      category: 'Frocks',
    ),
    Product(
      id: '5',
      name: 'Blue Floral Dress For Women',
      imagePath: 'assets/images/floral_dress.png',
      price: 120.0,
      rating: 4.5,
      soldCount: 200,
      category: 'Dress',
      isSpecialOffer: true,
      specialOfferPercentage: 20.0,
    ),
    Product(
      id: '6',
      name: 'Floral Party Dress',
      imagePath: 'assets/images/floral_dress.png',
      price: 300.0,
      rating: 4.8,
      soldCount: 150,
      category: 'Dress',
      isSpecialOffer: true,
      specialOfferPercentage: 40.0,
    ),
  ];
  
  static const User currentUser = User(
    id: 'u1',
    name: 'John Doe',
    email: 'john@example.com',
  );
}
