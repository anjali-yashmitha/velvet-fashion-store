import 'package:flutter/material.dart';
import '../dummy_data/models.dart';

class CartProvider with ChangeNotifier {
  // A map to store our cart items. The key is the product ID.
  final Map<String, CartItem> _items = {};

  // Read-only access to the items
  Map<String, CartItem> get items => _items;

  // Calculate total number of unique items
  int get itemCount => _items.length;

  // Calculate the total price of everything in the cart
  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });
    return total;
  }

  // Function to add a product to the cart
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      // If the item is already in the cart, just increase the quantity
      _items.update(
        product.id,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          product: existingCartItem.product,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      // If it's a new item, add it to the cart with a quantity of 1
      _items.putIfAbsent(
        product.id,
        () => CartItem(
          id: DateTime.now().toString(), // Give the cart entry a unique ID
          product: product,
          quantity: 1,
        ),
      );
    }
    // This tells the app to refresh any screens showing the cart!
    notifyListeners();
  }

  // Function to empty the cart after checkout
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
