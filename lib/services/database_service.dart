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

  // Fetch a single product by ID
  Future<Product?> getProductById(String id) async {
    try {
      DocumentSnapshot doc = await _db.collection('products').doc(id).get();
      if (!doc.exists) return null;
      
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return Product(
        id: doc.id,
        name: data['name'] ?? '',
        imagePath: data['imagePath'] ?? '',
        price: (data['price'] ?? 0).toDouble(), 
        rating: (data['rating'] ?? 0).toDouble(),
        soldCount: data['soldCount'] ?? 0,
        category: data['category'] ?? '',
        isSpecialOffer: data['isSpecialOffer'] ?? false,
        specialOfferPercentage: data['specialOfferPercentage'] != null 
            ? (data['specialOfferPercentage']).toDouble() 
            : null,
      );
    } catch (e) {
      debugPrint("Error fetching product: $e");
      return null;
    }
  }

  // Function to save a new order to Firestore
  Future<void> placeOrder(Map<String, dynamic> orderData) async {
    try {
      await _db.collection('orders').add(orderData);
    } catch (e) {
      debugPrint("Error placing order: $e");
      rethrow;
    }
  }

  // Fetch orders for a specific user (Newest First)
  Future<List<Map<String, dynamic>>> getUserOrders(String userId) async {
    try {
      QuerySnapshot snapshot = await _db
          .collection('orders')
          .where('userId', isEqualTo: userId)
          .get();

      // 1. Convert the cloud data into a list
      List<Map<String, dynamic>> orders = snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['orderId'] = doc.id; 
        return data;
      }).toList();

      // 2. Sort the list so the newest dates ('b') come before older dates ('a')
      orders.sort((a, b) {
        // We use the orderDate string we saved during checkout
        String dateA = a['orderDate'] ?? '';
        String dateB = b['orderDate'] ?? '';
        return dateB.compareTo(dateA); 
      });

      return orders;
    } catch (e) {
      debugPrint("Error fetching orders: $e");
      return [];
    }
  }

  // Fetch user profile data
  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      DocumentSnapshot doc = await _db.collection('users').doc(userId).get();
      if (doc.exists) {
        return doc.data() as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      debugPrint("Error fetching user profile: $e");
      return null;
    }
  }

  // Update or Create user profile data
  Future<void> updateUserProfile(String userId, Map<String, dynamic> profileData) async {
    try {
      // SetOptions(merge: true) ensures we update existing fields without deleting others
      await _db.collection('users').doc(userId).set(profileData, SetOptions(merge: true));
    } catch (e) {
      debugPrint("Error updating user profile: $e");
      rethrow;
    }
  }
}
