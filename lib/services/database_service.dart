import 'package:cloud_firestore/cloud_firestore.dart';
import '../shared/dummy_data/models.dart';
import 'package:flutter/foundation.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Fetch all products from Firestore
  Future<List<Product>> getProducts() async {
    try {
      // Go to the 'products' collection and get all documents
      QuerySnapshot snapshot = await _db.collection('products').get();
      
      // Convert the raw cloud data into our Product model
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return Product(
          id: doc.id,
          name: data['name'] ?? '',
          imagePath: data['imagePath'] ?? '',
          // Use .toDouble() to prevent crash if Firebase accidentally sends an int instead of double
          price: (data['price'] ?? 0).toDouble(), 
          rating: (data['rating'] ?? 0).toDouble(),
          soldCount: data['soldCount'] ?? 0,
          category: data['category'] ?? '',
          isSpecialOffer: data['isSpecialOffer'] ?? false,
          specialOfferPercentage: data['specialOfferPercentage'] != null 
              ? (data['specialOfferPercentage']).toDouble() 
              : null,
        );
      }).toList();
    } catch (e) {
      debugPrint("Error fetching products: $e");
      return []; // Return empty list if there's an error
    }
  }
}
