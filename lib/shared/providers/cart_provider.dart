import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../dummy_data/models.dart';

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;
  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });
    return total;
  }

  // NEW: When Provider is created, automatically load saved cart
  CartProvider() {
    loadCart();
  }

  // --- ADD ITEM ---
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      _items.update(
        product.id,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          product: existingCartItem.product,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        product.id,
        () => CartItem(
          id: DateTime.now().toString(),
          product: product,
          quantity: 1,
        ),
      );
    }
    notifyListeners();
    _saveCart(); // Save after adding
  }

  // --- NEW: MINUS BUTTON LOGIC ---
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;
    
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          product: existingCartItem.product,
          quantity: existingCartItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
    _saveCart(); // Save after removing
  }

  // --- NEW: TRASH ICON LOGIC (Delete completely) ---
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
    _saveCart(); // Save after deleting
  }

  // --- EMPTY CART (Used in checkout) ---
  void clearCart() {
    _items.clear();
    notifyListeners();
    _saveCart(); // Save after clearing
  }

  // ==========================================
  // PERSISTENCE LOGIC (Saving to phone memory)
  // ==========================================

  // Save Cart to SharedPreferences
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    // Convert Map of CartItems to a list of JSON maps
    final cartData = _items.values.map((item) => item.toJson()).toList();
    // Encode to a single JSON String and save
    prefs.setString('user_cart', json.encode(cartData));
  }

  // Load Cart from SharedPreferences
  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString('user_cart');

    if (cartString != null) {
      // Decode the string back into a list
      final List<dynamic> cartData = json.decode(cartString);
      
      // Rebuild the map
      Map<String, CartItem> loadedItems = {};
      for (var item in cartData) {
        final cartItem = CartItem.fromJson(item);
        loadedItems[cartItem.product.id] = cartItem;
      }

      _items = loadedItems;
      notifyListeners(); // Tell the UI to update with saved data
    }
  }
}
